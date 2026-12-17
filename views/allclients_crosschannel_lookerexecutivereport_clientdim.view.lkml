view: allclients_crosschannel_lookerexecutivereport_clientdim {
  # Client reference: canonical + legal name and active period. One row per client.
  # Loaded in Snowflake (113 rows, 2026-12-17).
  sql_table_name: DWH.DBO."AllClients_CrossChannel_LookerExecutiveReport_clientdim" ;;

  dimension: client_name {
    primary_key: yes
    hidden: yes
    sql: ${TABLE}."ClientName" ;;
  }

  dimension: client_group {
    group_label: "Client"
    label: "Client Group"
    description: "Parent group (e.g. Meta for every Meta/Facebook client). Not in the mapping = raw client name."
    sql: COALESCE(${TABLE}."ClientGroup", ${cross_channel_autopacing_perf_looker_dtable.client_name_mapped}) ;;
  }

  dimension: client_legal_name {
    group_label: "Client"
    label: "Client Legal Name"
    sql: ${TABLE}."ClientLegalName" ;;
  }

  dimension: client_legal_name_display {
    group_label: "Client"
    label: "Client Legal Name (or name)"
    description: "Legal name when known; otherwise the mapped client name. Used by the app's Show as switch."
    sql: COALESCE(${TABLE}."ClientLegalName", ${cross_channel_autopacing_perf_looker_dtable.client_name_mapped}) ;;
  }

  dimension_group: client_from {
    group_label: "Client"
    label: "Client From"
    type: time
    timeframes: [date, month, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}."ClientFrom" ;;
  }

  dimension_group: client_until {
    group_label: "Client"
    label: "Client Until"
    description: "Empty = still a client."
    type: time
    timeframes: [date, month, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}."ClientUntil" ;;
  }

  dimension: is_active_client {
    group_label: "Client"
    label: "Is Active Client"
    description: "Yes = no end date, or end date today or later."
    type: yesno
    sql: ${TABLE}."ClientUntil" IS NULL OR ${TABLE}."ClientUntil" >= CURRENT_DATE ;;
  }

  dimension: client_status {
    group_label: "Client"
    label: "Client Status"
    sql: CASE
           WHEN ${TABLE}."ClientName" IS NULL THEN 'Not mapped'
           WHEN ${TABLE}."ClientUntil" IS NULL OR ${TABLE}."ClientUntil" >= CURRENT_DATE THEN 'Active'
           ELSE 'Former'
         END ;;
    suggestions: ["Active", "Former", "Not mapped"]
  }
}
