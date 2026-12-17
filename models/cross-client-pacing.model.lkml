# Define the database connection to be used for this model.
connection: "snowflake-dwh"

# include all the views
include: "/views/**/*.view.lkml"

datagroup: cross_client_pacing_default_datagroup {
  # sql_trigger: SELECT MAX(id) FROM etl_log;;
  max_cache_age: "1 hour"
}

persist_with: cross_client_pacing_default_datagroup

explore: cross_channel_autopacing_perf_looker_dtable {
  # Mapping tables (DTB-162). Both are many_to_one, so they never fan out Spend
  # as long as their keys are unique (PK on PLATFORM + ACCOUNT_ID in the accountdim table).
  join: allclients_crosschannel_lookerexecutivereport_accountdim {
    type: left_outer
    relationship: many_to_one
    sql_on: ${allclients_crosschannel_lookerexecutivereport_accountdim.platform} = ${cross_channel_autopacing_perf_looker_dtable.platform}
      AND ${allclients_crosschannel_lookerexecutivereport_accountdim.account_id} = ${cross_channel_autopacing_perf_looker_dtable.account_id} ;;
  }

  # Mapped owner first; accounts not in the mapping fall back to the raw client name.
  join: allclients_crosschannel_lookerexecutivereport_clientdim {
    type: left_outer
    relationship: many_to_one
    sql_on: ${allclients_crosschannel_lookerexecutivereport_clientdim.client_name} = ${cross_channel_autopacing_perf_looker_dtable.client_name_mapped} ;;
  }
}
