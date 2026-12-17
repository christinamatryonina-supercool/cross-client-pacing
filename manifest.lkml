# DEPT Cross-Client Pulse as a LookML extension (DTB-162).
# Inline Data Apps can't download files since Looker 26.24; an extension with
# use_downloads can, which the app's "CSV" buttons need.
# Source: dept_cross_client_pulse.js. Bundle: dept_cross_client_pulse_ext.js (generated, do not edit).

application: dept_cross_client_pulse {
  label: "DEPT Cross-Client Pulse"
  file: "dept_cross_client_pulse_ext.js"
  mount_points: {
    dashboard_tile: yes
    standalone: yes
  }
  entitlements: {
    core_api_methods: ["run_inline_query", "dashboard", "dashboard_element"]
    external_api_urls: ["https://www.gstatic.com"]
    use_downloads: yes
  }
}
