view: allclients_crosschannel_lookerexecutivereport_accountdim {
  # Account -> client, with DTB-138 audit source, status and DEPT management. One row per (platform, account).
  # DDL: snowflake/allclients_crosschannel_lookerexecutivereport_accountdim.sql
  sql_table_name: DWH.DBO."AllClients_CrossChannel_LookerExecutiveReport_accountdim" ;;

  dimension: pk {
    primary_key: yes
    hidden: yes
    sql: ${TABLE}."Platform" || '|' || ${TABLE}."AccountID" ;;
  }

  dimension: platform {
    hidden: yes
    sql: ${TABLE}."Platform" ;;
  }

  dimension: account_id {
    hidden: yes
    sql: ${TABLE}."AccountID" ;;
  }

  dimension: client_name {
    hidden: yes
    description: "Owner client from the mapping. Use Client (mapped) in the fact view instead."
    sql: ${TABLE}."ClientName" ;;
  }

  dimension: account_name {
    hidden: yes
    description: "Latest account name in the dtable (the fact view already has Account Name)."
    sql: ${TABLE}."AccountName" ;;
  }

  dimension: account_source {
    group_label: "Account"
    label: "Account Source"
    description: "From the DTB-138 audit. Pre-existing = account DEPT already had. Added = account identified through the audit. Check Status = in the dashboard data but not in the audit inventory. Not mapped = not in the mapping table."
    sql: COALESCE(${TABLE}."AccountSource", 'Not mapped') ;;
    suggestions: ["Pre-existing", "Added", "Check Status", "Not mapped"]
  }

  dimension: account_status {
    group_label: "Account"
    label: "Account Status"
    description: "From the DTB-138 audit: Active / Inactive. Check Status = not in the audit inventory."
    sql: COALESCE(${TABLE}."AccountStatus", 'Not mapped') ;;
    suggestions: ["Active", "Inactive", "Check Status", "Not mapped"]
  }

  dimension: dept_management {
    group_label: "Account"
    label: "DEPT Management"
    description: "From the DTB-138 audit: Managed / Not Managed. Check Status = not in the audit inventory."
    sql: COALESCE(${TABLE}."DeptManagement", 'Not mapped') ;;
    suggestions: ["Managed", "Not Managed", "Check Status", "Not mapped"]
  }

  dimension: is_mapped {
    group_label: "Account"
    label: "Account Is Mapped"
    type: yesno
    sql: ${TABLE}."AccountID" IS NOT NULL ;;
  }

  dimension_group: updated {
    group_label: "Account"
    label: "Account Mapping Updated"
    type: time
    timeframes: [raw, date]
    sql: ${TABLE}."update_ts" ;;
  }
}
