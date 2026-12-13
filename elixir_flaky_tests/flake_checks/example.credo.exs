%{
  configs: [
    %{
      name: "default",
      checks: %{
        extra: [
          {FlakeChecks.ArrayAggWithoutOrder, [files: %{included: ["lib/"]}]},
          {FlakeChecks.AssertPatchAfterRenderPatch, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.ConfirmFormWithoutBarrier, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.ConstantAdvisoryLock, [files: %{included: ["lib/"]}]},
          {FlakeChecks.CrossFileHardcodedUniqueValue, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.DdlInAsyncTest, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.EmptyCaptureWithAsync, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.EmptyOrUnimplementedTest, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.EnvWriteWithoutRestore, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.FunWithFlagsWriteWithAsync, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.GetOrInsertCatalogRow, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.GlobalLoggerLevel, [files: %{included: ["lib/", "test/**/*.exs"]}]},
          {FlakeChecks.GlobalStateWithAsync, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.HardcodedIdInsertInAsyncTest, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.LiveViewEndsWithPendingExpect, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.MixShellOutsideHelper, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.MixedFrozenClock, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.MockWithAsync, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.MoxGlobalWithoutCleanup, [files: %{included: ["test/"]}]},
          {FlakeChecks.MoxWithoutVerification, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.NoBareTaskInLiveView, [files: %{included: ["lib/"]}]},
          {FlakeChecks.NoBareTaskStart, [files: %{included: ["lib/"]}]},
          {FlakeChecks.NoMigrationTests, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.NoMocks, [files: %{included: ["config/"], excluded: ["config/dev.exs", "config/test.exs"]}]},
          {FlakeChecks.NoNewMockImport, [files: %{included: ["test/"]}]},
          {FlakeChecks.NoRandomFactoryValues, [files: %{included: ["test/support/"]}]},
          {FlakeChecks.NoRawUnboxedRun, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.NoSleepInTests, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.NoWallClockInFactories, [files: %{included: ["test/support/"]}]},
          {FlakeChecks.NoWallClockOutsideClock, [files: %{included: ["lib/"]}]},
          {FlakeChecks.ObanUniqueConflictWithoutPinnedTime, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.OnExitDb, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.OrderByWithoutTieBreaker, [files: %{included: ["lib/"]}]},
          {FlakeChecks.PassthroughClockStub, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.PutEnvWithAsync, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.RefuteShortLiteralMatch, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.RemOfUniqueInteger, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.RequireFreezeClock, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.SandboxModeInAsyncTest, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.SeedsInAsyncTest, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.ShortBarrierTimeout, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.SkipTagRequiresTicket, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.StructTermSort, [files: %{included: ["lib/"]}]},
          {FlakeChecks.TodayHelperUsesClock, [files: %{included: ["lib/"]}]},
          {FlakeChecks.UncheckedRenderAsync, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.UnseededRandomInTest, [files: %{included: ["test/**/*.exs"]}]},
          {FlakeChecks.WallClockWithFreezeClock, [files: %{included: ["test/**/*.exs"]}]}
        ]
      }
    }
  ]
}
