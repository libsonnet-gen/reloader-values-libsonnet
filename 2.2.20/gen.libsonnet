{
  reloader: {
    leaderElection: {
      withLeaseDuration(leaseDuration): { reloader+: { leaderElection+: { leaseDuration: leaseDuration } } },
      withRenewDeadline(renewDeadline): { reloader+: { leaderElection+: { renewDeadline: renewDeadline } } },
      withRetryPeriod(retryPeriod): { reloader+: { leaderElection+: { retryPeriod: retryPeriod } } },
    },
    service: {
      // Transforms each element using the function f.
      mapIpFamilies(f): { reloader+: { service+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      withIpFamilies(ipFamilies): { reloader+: { service+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { reloader+: { service+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // Allowed values: `"SingleStack"`, `"PreferDualStack"`, `"RequireDualStack"`
      withIpFamilyPolicy(ipFamilyPolicy): { reloader+: { service+: { ipFamilyPolicy: ipFamilyPolicy } } },
    },
    withLeaderElection(leaderElection): { reloader+: { leaderElection: leaderElection } },
    // **Note:** This function merges passed data with existing values
    withLeaderElectionMixin(leaderElection): { reloader+: { leaderElection+: leaderElection } },
    // Allowed values: `"default"`, `"env-vars"`, `"annotations"`
    withReloadStrategy(reloadStrategy): { reloader+: { reloadStrategy: reloadStrategy } },
    withService(service): { reloader+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { reloader+: { service+: service } },
  },
  withReloader(reloader): { reloader: reloader },
  // **Note:** This function merges passed data with existing values
  withReloaderMixin(reloader): { reloader+: reloader },
}
