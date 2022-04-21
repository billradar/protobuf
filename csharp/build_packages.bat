<<<<<<< HEAD   (13db07 Merge "Merge remote-tracking branch 'aosp/upstream-master' i)
=======
@rem Builds Google.Protobuf NuGet packages

dotnet restore src/Google.Protobuf.sln
dotnet pack -c Release src/Google.Protobuf.sln -p:ContinuousIntegrationBuild=true || goto :error

goto :EOF

:error
echo Failed!
exit /b %errorlevel%
>>>>>>> BRANCH (24a801 Merge pull request #9402 from acozzette/merge-3.19.x)
