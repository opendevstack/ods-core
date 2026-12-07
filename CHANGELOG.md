# Changelog

## Unreleased
- Add new parameter to webhook-proxy release-manager ([#1428](https://github.com/opendevstack/ods-core/pull/1428)
### Added
- Add client credentials support to external services templates in the ODS API Service ([#1388](https://github.com/opendevstack/ods-core/pull/1388))

### Changed
- Use sparse checkout for the Jenkins shared library's `src`, `vars`, and `resources` directories and configure depth-1 cloning ([#1](https://github.com/matzehecht/ods-core/pull/1))
- Update configmap-reader role to include application.properties- #1425⁠ ([#1425](https://github.com/opendevstack/ods-core/pull/1425))
- Updated encrypt and decrypt scripts for ods-api-service #1429⁠ ([#1425](https://github.com/opendevstack/ods-core/pull/1429))

### Fixed
- Fixed Jenkinsfile script + shell commands to escape untrusted shell parameters ([#1426](https://github.com/opendevstack/ods-core/pull/1426))

## [4.14.6] - 2026-11-06
### Fixed
- Update CD_USER_TYPE validation to include 'project' ([#1424](https://github.com/opendevstack/ods-core/pull/1424))

## [4.14.5] - 2026-10-26
### Fixed
- Allow the config item template placeholder in release-manager build validation ([#1416](https://github.com/opendevstack/ods-core/pull/1416))

## [4.14.4] - 2026-10-23
### Changed
- Update Aquacli version from 2022.4.829 to 2022.4.941 ([1413](https://github.com/opendevstack/ods-core/pull/1413))

## [4.14.3] - 2026-10-19
### Fixed
- Add WEBHOOK_ALLOWED_IP_RANGES parameter for webhook proxy IP whitelisting ([1412](https://github.com/opendevstack/ods-core/pull/1412))

## [4.14.2] - 2026-10-19
### Fixed
- Fix Tailor parameter naming conflict in Jenkins agent base Dockerfile ([1411](https://github.com/opendevstack/ods-core/pull/1411))

## [4.14.1] - 2026-10-15

### Fixed
- Fix indentation and format in deployment and secret configuration files ([#1398](https://github.com/opendevstack/ods-core/pull/1410/))

## [4.14.0] - 2026-10-13

### Added
- Webhook proxy security enhancements ([#1398](https://github.com/opendevstack/ods-core/pull/1398/))
- Webhook proxy security hardening ([1408](https://github.com/opendevstack/ods-core/pull/1408))
- Clean up configuration ([#1404](https://github.com/opendevstack/ods-core/pull/1404))

### Changed
- Adapt webhook proxy to use HMAC ([#1403](https://github.com/opendevstack/ods-core/pull/1403))
- Remove excesive permisions ([#1407](https://github.com/opendevstack/ods-core/pull/1407))

### Fixed
- Fixes VIT0089540 ([#1395](https://github.com/opendevstack/ods-core/pull/1395))
- Fixed VIT0089535 ([#1394](https://github.com/opendevstack/ods-core/pull/1394))
- Fixed VIT0089533 ([#1397](https://github.com/opendevstack/ods-core/pull/1397))
- Fixed VIT0089531 ([#1393](https://github.com/opendevstack/ods-core/pull/1393))
- Fixed VIT0089530 ([#1392](https://github.com/opendevstack/ods-core/pull/1392))
- Harden post-creation scripts against RCE and credential exfiltration: remove `CD_PASSWORD` from the scripts environment and restrict the scripts/config repositories to an explicit `POST_CREATION_SCRIPTS_REPO_ALLOWLIST` (finding F-05) ([#1396] https://github.com/opendevstack/ods-core/pull/1396)

## [4.13.3] - 2026-10-28
### Fixed
- Fix emudhra certificates issue ([1418](https://github.com/opendevstack/ods-core/pull/1418))

## [4.13.2] - 2026-08-13
### Fixed
- Fix Git plugins that broke Jenkins ([#1401](https://github.com/opendevstack/ods-core/pull/1401))

## [4.13.1] - 2026-07-30
### Fixed
- Fix jenkins plugins ([#1399](https://github.com/opendevstack/ods-core/pull/1399))

## [4.13.0] - 2026-07-01
### Changed
- Jenkins master and agent maintenance. Add Rhel9 variant and make it default ([#1361](https://github.com/opendevstack/ods-core/pull/1361))
- Update tailor to 1.4.0 ([#1373](https://github.com/opendevstack/ods-core/pull/1373))
- Update Jenkins java version to jdk 21 ([#1374](https://github.com/opendevstack/ods-core/pull/1374))
- Add new configuration for the ODS API Service ([1375](https://github.com/opendevstack/ods-core/pull/1375)) ([1377](https://github.com/opendevstack/ods-core/pull/1377))([1378](https://github.com/opendevstack/ods-core/pull/1378))([1379](https://github.com/opendevstack/ods-core/pull/1379))([1380](https://github.com/opendevstack/ods-core/pull/1380))([1382](https://github.com/opendevstack/ods-core/pull/1382))([1383](https://github.com/opendevstack/ods-core/pull/1383)) ([1386](https://github.com/opendevstack/ods-core/pull/1386))
- Change the way the certificates are installed in the container of ods-api-service to update the cacert ([1381](https://github.com/opendevstack/ods-core/pull/1381))
- Add OpenID Connect Provider plugin to jenkins master image ([1390](https://github.com/opendevstack/ods-core/pull/1390)) 

## [4.12.1] - 2026-03-03
### Fixed
- Fix api service dockerfile ([#1372](https://github.com/opendevstack/ods-core/pull/1372))

## [4.12.0] - 2026-03-02
### Changed
- Improved automatic tests for the quickstarters ([#1362](https://github.com/opendevstack/ods-core/pull/1362))
- Update keystore path in import_certs.sh script ([#1365](https://github.com/opendevstack/ods-core/pull/1365))
- Added allure plugin and command line installation to jenkins master image ([#1364](https://github.com/opendevstack/ods-core/pull/1364))
- Remove unnecessary configurations from ods-api-service ([#1366](https://github.com/opendevstack/ods-core/pull/1366))

### Fixed
- Fix e2e jenkins artifacts fetch ([#1369](https://github.com/opendevstack/ods-core/pull/1369))

## [4.11.1] - 2025-12-05

### Changed
- Adapted Sonarqube server configuration to make projects private and have custom gate ([#1347](https://github.com/opendevstack/ods-core/pull/1347))

## [4.11.0] - 2025-12-03

### Added
- New core component, OpenDevStack API service ([#1356](https://github.com/opendevstack/ods-core/pull/1356)) & ([#1357](https://github.com/opendevstack/ods-core/pull/1357))

### Changed
- Change Cnes report to custom SonarQube report ([#1354](https://github.com/opendevstack/ods-core/pull/1354))
- Update Aqua cli to 2022.4.829 ([#1353](https://github.com/opendevstack/ods-core/pull/1353))
- Update SonarQube and use local image for database ([#1343](https://github.com/opendevstack/ods-core/pull/1343))
- Cleanup SonarQube backup process as data folder for server does not need backup ([#1355](https://github.com/opendevstack/ods-core/pull/1355))

## [4.10.0] - 2025-10-08
### Added
- Added post creation process ([#1351](https://github.com/opendevstack/ods-core/pull/1351))

## Changed
- Update Aqua cli to 760 ([#1344](https://github.com/opendevstack/ods-core/pull/1344))

## [4.9.1] - 2025-10-08
### Changed
- Nexus storage change ([#1341](https://github.com/opendevstack/ods-core/issues/1341))
- Update PVC migration script, adding threads to rsync execution ([#1345](https://github.com/opendevstack/ods-core/pull/1345))
- Improve Nexus cronjobs for snapshots ([#1349](https://github.com/opendevstack/ods-core/pull/1349))

## [4.9.0] - 2025-8-06

- Security improvements ([#1328](https://github.com/opendevstack/ods-core/pull/1328))
- Added Helm Opentelemetry Collector Infrastructure configuration (([#1339](https://github.com/opendevstack/ods-core/issues/1339))

## [4.8.0] - 2025-4-10

### Added

- Update CODEOWNERS ([#1329](https://github.com/opendevstack/ods-core/issues/1329))
- Add packages carvel/imgpkg and yg ([#1322](https://github.com/opendevstack/ods-core/issues/1322))
- Adde mask-passwords and office 365 connector plugins in Jenkins ([#1313](https://github.com/opendevstack/ods-core/issues/1313)) and ([#1316](https://github.com/opendevstack/ods-core/issues/1316))
- Add package cosign ([#1323](https://github.com/opendevstack/ods-core/issues/1323))

### Changed
- Updated Aqua CLI ([#1325](https://github.com/opendevstack/ods-core/pull/1325)) & ([#1332](https://github.com/opendevstack/ods-core/pull/1332))
- Fix Jenkins pipeline removal issue and update to golang 1.24 ([#1331](https://github.com/opendevstack/ods-core/issues/1331))

### Fixed

- Webhook proxy BC recretion issue ([#1265](https://github.com/opendevstack/ods-core/issues/1265))
- Fix Go version without 1.N.P syntax ([#1337](https://github.com/opendevstack/ods-core/pull/1337))

## [4.7.0] - 2025-1-27

### Changed

- Webhook Proxy maintenance ([#1298](https://github.com/opendevstack/ods-core/pull/1298))
- Update SonarQube to 10.6 non LTS ([#1300](https://github.com/opendevstack/ods-core/issues/1300))
- Update SonarQube to 10.8 non LTS ([#1310](https://github.com/opendevstack/ods-core/pull/1310))
- Update Nexus to version 3.70.3 ([#1298](https://github.com/opendevstack/ods-core/pull/1308))
- Jenkins maintenance ([#1299](https://github.com/opendevstack/ods-core/pull/1299)) and update java version in Jenkins ([#1295](https://github.com/opendevstack/ods-core/issues/1295))

### Fixed

- Adjust Jenkins plugin version ([#1310](https://github.com/opendevstack/ods-core/pull/1313))

## [4.6.0] - 2024-10-23

### Changed
- Update Aqua CLI version ([#1298](https://github.com/opendevstack/ods-core/pull/1298))

## [4.5.1] - 2024-07-17

### Added
- Added webhook proxy logic to skip requests with the ref id starting with "refs/notes/" ([#1288](https://github.com/opendevstack/ods-core/pull/1288))

### Changed
- Update SonarQube to 9.9.6 ([#1292](https://github.com/opendevstack/ods-core/pull/1292))

## [4.5.0] - 2024-06-06

### Added
- Add availability check for DocGen pod ([#1277](https://github.com/opendevstack/ods-core/pull/1277))

### Changed
- Update SonarQube to 9.9.5 and configure resources for Nexus and Sonarqube in ods-configuration ([#1283](https://github.com/opendevstack/ods-core/pull/1283))
- Update Nexus to 3.68.1-java11 to address a critical vulnerability ([#1286](https://github.com/opendevstack/ods-core/pull/1286))

## [4.4.0] - 2024-04-22

### Fixed
- Update Nexus to version 3.67.1-java11 for Critical Bug Fix ([#1271](https://github.com/opendevstack/ods-core/pull/1271))

### Changed
- Nexus Maintenance (update version to latest, helm migration) ([#1242](https://github.com/opendevstack/ods-core/issues/1242))
- Update api version in ocp templates for image, buildconfig, route and deploymentconfig ([#1072](https://github.com/opendevstack/ods-jenkins-shared-library/issues/1072))
- SonarQube Maintenance (LTS update, DB update, SAML setup) ([#1211](https://github.com/opendevstack/ods-core/issues/1211))
- Update Jenkins and plugins to version v2.426.3, update agent and packages. Switch base image from "registry.redhat.io/openshift4/ose" to "registry.redhat.io/ocp-tools-4" [#1270](https://github.com/opendevstack/ods-core/pull/1270)

## [4.3.1] - 2024-02-19

### Fixed
- Aqua scanner and Helm deployment conflict fix for jenkins agent ([#1067](https://github.com/opendevstack/ods-jenkins-shared-library/issues/1067))
- Aligned Prov-app configuration, increasing the timeouts and fixed jenkins agent image in configuration sample ([#1259](https://github.com/opendevstack/ods-core/issues/1259))

## [4.3.0] - 2023-07-03

### Added
- Added webhook proxy feature to check for Jenkins availability ([#1221](https://github.com/opendevstack/ods-core/issues/1221))
- Add SonarQube Rust plugin ([#1220](https://github.com/opendevstack/ods-core/issues/1220))
- Added Trivy into jenkins agent base ([#1236](https://github.com/opendevstack/ods-core/issues/1236))

### Changed
- Jenkins maintenance, set durability to max performance and remove legacy plugin ([#1225](https://github.com/opendevstack/ods-core/pull/1225))
- Jenkins maintenance, Update resources for deployment for optimal usage ([#1224](https://github.com/opendevstack/ods-core/issues/1224))
- Jenkins maintenance, Update jenkins base image, plugins, git-lfs, aquacli ([#1224](https://github.com/opendevstack/ods-core/issues/1224))
- Bump helm-diff plugin version ([#1226](https://github.com/opendevstack/ods-core/issues/1226))
- Bump helm-diff plugin version to 3.8.1 ([#1239](https://github.com/opendevstack/ods-core/pull/1239))

### Fixed
- Memory malloc arena fix for Jenkins ([#1217](https://github.com/opendevstack/ods-core/pull/1217))

## [4.2.0] - 2023-02-21

- Maintenance, update nexus to version 3.45.1 ([#1201](https://github.com/opendevstack/ods-core/pull/1201))
- Update Containers Probes in Jenkins ([#1191](https://github.com/opendevstack/ods-core/issues/1191))
- Upgrade SonarQube to version 8.9 LTS, removal of plugins that are now bundled ([#1075](https://github.com/opendevstack/ods-core/issues/1075))
- Maintenance, update helm to version 3.11.0 and update deps ([#1203](https://github.com/opendevstack/ods-core/issues/1203))
- Maintenance, update snyk to version 1.1097.0 ([#1203](https://github.com/opendevstack/ods-core/issues/1199))
- Removal of Centos and deprecation of ODSBox ([#1209](https://github.com/opendevstack/ods-core/issues/1209))

## [4.1.1] - 2022-11-24

- Fix CI/CD problems in Jenkins pipelines ([#1177](https://github.com/opendevstack/ods-core/pull/1177))
- Fixes Python agent does not seems to have java in the path ([#685](https://github.com/opendevstack/ods-quickstarters/issues/685))
- Removes existing differences between jenkins agent base image in Centos 7 and UBI 8 ([#1181](https://github.com/opendevstack/ods-core/pull/1181))
- Upgrade to Java 11 Jenkins master and agents and increase logging to know why they sometimes die ([#1185](https://github.com/opendevstack/ods-core/pull/1185))

## [4.1] - 2022-11-17

- Create Dockerfile.rhel7 and Dockerfile.centos7 with respectives plugins.rhel7.txt and plugins.centos7.txt definitions  ([1000](https://github.com/opendevstack/ods-core/issues/1000))
- Change FROM image of SonarQube to avoid build problems in the AdoptJDK11 ([994](https://github.com/opendevstack/ods-core/pull/994))
- Fix port from 3.x for SonarQube libressl issue - change to openssl ([#996](https://github.com/opendevstack/ods-core/issues/996))
- Fix mro and docgen tests adding ODS_BITBUCKET_PROJECT param ([#1014](https://github.com/opendevstack/ods-core/pull/1014))
- Configure buildbot to build 4.x branch ([1016](https://github.com/opendevstack/ods-core/pull/1016))
- Add 4.x build status badge to README ([1017](https://github.com/opendevstack/ods-core/pull/1017))
- Update plugins.rhel7.txt ([1023](https://github.com/opendevstack/ods-core/pull/1023))
- `make` is missing from Jenkins agent images in OpenShift 4 ([1025](https://github.com/opendevstack/ods-core/issues/1025))
- Update ods.service in order to startup the ods service correctly ([1042](https://github.com/opendevstack/ods-core/pull/1042))
- Add dependency to docker.service in ods systemd service definition ([1045](https://github.com/opendevstack/ods-core/pull/1045))
- Add support for ods-saas-service quickstarter ([#1033](https://github.com/opendevstack/ods-core/pull/1033))
- ODS AMI build failing due to broken helm diff package ([#1083](https://github.com/opendevstack/ods-core/pull/1083))
- ODS AMI CI build fails with Prov APP (ocp check precondition) ([#1117](https://github.com/opendevstack/ods-core/pull/1117))
- Add plugins necessary to upgrade to 4.9 base image in the list of managed plugins ([#1121](https://github.com/opendevstack/ods-core/pull/1121))
- Upgraded atlassian suite to 8.20.6 and added functionality to upgrade without reinstalling all the box.
- Upgrades needed by Github and Jenkins pipelines to work again. Includes some pipeline modifications to detect errors early.
- Upgrades atlassian suite ([#1138](https://github.com/opendevstack/ods-core/issues/1138))
- deploy.sh checks that services started are up and ensures resolv.conf is updated if service ip changes ([#1152](https://github.com/opendevstack/ods-core/pull/1152))
- Remove Jcenter from Nexus ([#804](https://github.com/opendevstack/ods-quickstarters/issues/804))
- Needed changes to run CI again, ported from task/upgrade-atlassian-stack. Run quickstarters in parallel, typos.
- Fixes Default jdk is not set in edpBox ([#1157](https://github.com/opendevstack/ods-core/pull/1157))
- Allow to choose the order in which quickstaters are build ([#1158](https://github.com/opendevstack/ods-core/pull/1158))
- Fix and prevent permission issues ([#1162](https://github.com/opendevstack/ods-core/issues/1162))
- Fixes Jenkins Memory problems reported ([#1161](https://github.com/opendevstack/ods-core/pull/1161))
- Update Aqua CLI version ([#1173](https://github.com/opendevstack/ods-core/pull/1173))

### Added

- Assign the owner as a label to the project ([#946](https://github.com/opendevstack/ods-core/pull/946))

### Fixed

- Do not replace multiple occurences of project in component name ([#1078](https://github.com/opendevstack/ods-core/issues/1078))
- ODS AMI build failing due to broken helm diff package ([#1083](https://github.com/opendevstack/ods-core/pull/1083))
- Jenkins Agent Base UBI8 fix new Centos repos ([#1093](https://github.com/opendevstack/ods-core/pull/1093))
- Jenkins Agent Base move from centos to UBI based repos ([#1093](https://github.com/opendevstack/ods-core/issues/1093))
- ODS AMI CI build fails with Prov APP (ocp check precondition) ([#1117](https://github.com/opendevstack/ods-core/pull/1117))
- Add plugins necessary to upgrade to 4.9 base image in the list of managed plugins ([#1121](https://github.com/opendevstack/ods-core/pull/1121))
- Upgrades needed by Github and Jenkins pipelines to work again. Includes some pipeline modifications to detect errors early. Ported from task/upgrade-atlassian-stack.
- Fixes bugs introduced while upgrading atlassian stack ([#1149](https://github.com/opendevstack/ods-core/pull/1149)). Backport of ([#1148](https://github.com/opendevstack/ods-core/pull/1148))
- deploy.sh checks that services started are up and ensures resolv.conf is updated if service ip changes ([#1153](https://github.com/opendevstack/ods-core/pull/1153))
- Fix and prevent permission issues ([#1162](https://github.com/opendevstack/ods-core/issues/1162))

### Changed

- Updated Tailor to 1.3.4 ([#1090](https://github.com/opendevstack/ods-core/issues/1090))
- Updates Atlassian suite ([#1138](https://github.com/opendevstack/ods-core/issues/1138)). Ported from task/upgrade-atlassian-stack.
- Remove Jcenter from Nexus ([#804](https://github.com/opendevstack/ods-quickstarters/issues/804))

## [4.0] - 2021-18-11

### Added
- Extend provisioning app configuration to allow to enable single page client ([#1009](https://github.com/opendevstack/ods-core/pull/1009))
- Install Aquasec scannercli on jenkins base image ([#976](https://github.com/opendevstack/ods-core/pull/976))
- Add changelog enforcer as GitHub Action to workflow ([#891](https://github.com/opendevstack/ods-core/issues/891))
- Narrow down system:authenticated permissions when creating new ODS project ([#942](https://github.com/opendevstack/ods-core/issues/942))
- Added SonarQube test for commercial editions ([#978](https://github.com/opendevstack/ods-core/pull/978))
- Added SonarQube apex plugin for enterprise and datacenter editions ([#977](https://github.com/opendevstack/ods-core/pull/977))
- Add pub key parameter to buildbot ([#956](https://github.com/opendevstack/ods-core/pull/956))
- Extends packer build to add a pub key as authorized key to odsbox ami image ([#953](https://github.com/opendevstack/ods-core/pull/953))
- Add script to generate the OpenVPN client profile for the ODS in a box
- Allow to configure database image for SonarQube ([#984](https://github.com/opendevstack/ods-core/pull/984))
- Add configmaps for cluster creation and ods box dev environment ([#989](https://github.com/opendevstack/ods-core/pull/989))
- Add new plugin for Jenkins ([#999](https://github.com/opendevstack/ods-core/issues/999))
- Create Dockerfile.rhel7 and Dockerfile.centos7 with respectives plugins.rhel7.txt and plugins.centos7.txt definitions  ([1000](https://github.com/opendevstack/ods-core/issues/1000))
- Change FROM image of SonarQube to avoid build problems in the AdoptJDK11 ([994](https://github.com/opendevstack/ods-core/pull/994))
- Fix port from 3.x for SonarQube libressl issue - change to openssl ([#996](https://github.com/opendevstack/ods-core/issues/996))
- Fix mro and docgen tests adding ODS_BITBUCKET_PROJECT param ([#1014](https://github.com/opendevstack/ods-core/pull/1014))
- Update plugins.rhel7.txt (backport 4.x) ([1024](https://github.com/opendevstack/ods-core/pull/1024))
- `make` is missing from Jenkins agent images in OpenShift 4 ([1025](https://github.com/opendevstack/ods-core/issues/1025))
- Update ods.service in order to startup the ods service correctly ([1042](https://github.com/opendevstack/ods-core/pull/1042))
- Add dependency to docker.service in ods systemd service definition ([1045](https://github.com/opendevstack/ods-core/pull/1045))
- Add support for ods-saas-service quickstarter ([#1033](https://github.com/opendevstack/ods-core/pull/1033))

### Changed

- ds-jupyter-notebook renamed to ds-jupyter-lab and upgrade to JupyterLab 3 ([#562](https://github.com/opendevstack/ods-quickstarters/issues/562))

- Updated Tailor to 1.3.4 ([#1090](https://github.com/opendevstack/ods-core/issues/1090))
- Updated Nexus to 3.40.1 ([#1164](https://github.com/opendevstack/ods-core/pull/1164))
- Simplify force auth configuration for sonarqube ([#986](https://github.com/opendevstack/ods-core/issues/986))

### Fixed
- ODS AMI build failed due to an installation error of chrome package ([#1054](https://github.com/opendevstack/ods-core/pull/1054))
- ODS AMI build failed due to jira missing permissions on jira data folder ([#1005](https://github.com/opendevstack/ods-core/pull/1005))
- ODS AMI build failed due to bitbucket crashed container ([#1001](https://github.com/opendevstack/ods-core/pull/1001))
- Preserve clusterIPs of services ([#983](https://github.com/opendevstack/ods-core/pull/983))
- Use storageClassName instead of annotation ([#985](https://github.com/opendevstack/ods-core/pull/985))
- Tailor detects drift in cluster IP addresses in OCP 4.7+ ([#683](https://github.com/opendevstack/ods-jenkins-shared-library/issues/683))
- Jenkins plugins version for OCP 3 ([#1000](https://github.com/opendevstack/ods-core/issues/1000))
- Fix config check ([#1037](https://github.com/opendevstack/ods-core/pull/1037))
- Update jenkins plugins ([#1040](https://github.com/opendevstack/ods-core/pull/1040))
- Update centos mirror ([#1097](https://github.com/opendevstack/ods-core/issues/1097))
- Drop prerelease of antora page version in 4.x (https://github.com/opendevstack/ods-documentation/issues/66)

### Removed

- ds-ml-service deprecated and moved to extra-quickstarters ([#568](https://github.com/opendevstack/ods-quickstarters/issues/568))

## [3.0] - 2020-08-11

### Added
- Publish ods images to Docker Hub ([#490](https://github.com/opendevstack/ods-core/issues/490))
- Add script to manage Bitbucket ODS project and repos ([#614](https://github.com/opendevstack/ods-core/pull/614))
- Support for http proxy for Nexus and Jenkins master ([#637](https://github.com/opendevstack/ods-core/issues/637))
- Add C# scanner plugin to Sonarqube ([#650](https://github.com/opendevstack/ods-core/issues/650))
- Add Groovy plugin ([#595](https://github.com/opendevstack/ods-core/pull/595))
- Configure Bitbucket "opendevstack" project name ([#347](https://github.com/opendevstack/ods-core/issues/347))
- Support "PR Opened" push event from Bitbucket ([#512](https://github.com/opendevstack/ods-core/issues/512))
- Check scripts with shellcheck ([#540](https://github.com/opendevstack/ods-core/pull/540))
- Add PHP plugin to Sonarqube ([#536](https://github.com/opendevstack/ods-core/issues/536))
- add doc gen service and new selectors ([#515](https://github.com/opendevstack/ods-core/pull/515))
- Add SonarQube readiness probe ([#495](https://github.com/opendevstack/ods-core/pull/495))
- Add AWS quickstarter into the Prov-app config map ([#970](https://github.com/opendevstack/ods-core/pull/970))

### Changed
- Updated start-and-follow-build script to wait for OpenShift build to complete sucessfully ([#939](https://github.com/opendevstack/ods-core/pull/939))
- Improve install documentation ([#730](https://github.com/opendevstack/ods-core/issues/730))
- Update proxy.groovy ([#691](https://github.com/opendevstack/ods-core/pull/691))
- Assign self-provisioner role to Jenkins serviceaccount ([#529](https://github.com/opendevstack/ods-core/pull/529))
- Read ODS_NAMESPACE from config ([#719](https://github.com/opendevstack/ods-core/pull/719))
- Bump Tailor to 1.2.0 ([#763](https://github.com/opendevstack/ods-core/pull/763))
- extend ods-core tests - to reflect a real installation qualification ([#646](https://github.com/opendevstack/ods-core/issues/646))
- always get tagged image - latest version ([#706](https://github.com/opendevstack/ods-core/pull/706))
- parameterize ProvApp cleanup of incomplete project config ([#699](https://github.com/opendevstack/ods-core/issues/699))
- update prov app configuration with properties basic auth and confluence adapter ([#696](https://github.com/opendevstack/ods-core/issues/696))
- ods-verify: parameterize bitbucket project and ocp one ([#677](https://github.com/opendevstack/ods-core/pull/677))
- Missing environment variables in env.sample file ([#664](https://github.com/opendevstack/ods-core/issues/664))
- set default spring profile in provision app explicity set 2 layers of configuration ([#656](https://github.com/opendevstack/ods-core/issues/656))
- run quickstarter tests after setup ([#644](https://github.com/opendevstack/ods-core/pull/644))
- Rename jenkins-slave-base to jenkins-agent-base ([#633](https://github.com/opendevstack/ods-core/issues/633))
- SQ token should be automatically added into ods-core.env and file committed into BB ([#624](https://github.com/opendevstack/ods-core/issues/624))
- Write updated SQ config values to ods-core.env ([#627](https://github.com/opendevstack/ods-core/pull/627))
- add original certificate importing for jenkins master, slave-base and sonarqube ([#611](https://github.com/opendevstack/ods-core/pull/611))
- Delete .kube directory before booting Jenkins ([#606](https://github.com/opendevstack/ods-core/pull/606))
- Configure URLs instead of hosts ([#259](https://github.com/opendevstack/ods-core/issues/259))
- Webhook proxy resource constraints ([#603](https://github.com/opendevstack/ods-core/pull/603))
- consistently set defaults for volume claims ([#589](https://github.com/opendevstack/ods-core/pull/589))
- Specify resource constraints for Nexus and SonarQube ([#596](https://github.com/opendevstack/ods-core/pull/596))
- create-projects: Exchange environment variable with proper command line arguments ([#333](https://github.com/opendevstack/ods-core/issues/333))
- Rename /and change labels of provision application ([#506](https://github.com/opendevstack/ods-core/issues/506))
- BuildConfig resources ([#571](https://github.com/opendevstack/ods-core/pull/571))
- Base ods-provision app & ods-doc-gen service on imagestreams rather than having only a DC ([#505](https://github.com/opendevstack/ods-core/issues/505))
- Rename Nexus OCP resources from nexus3 to nexus ([#509](https://github.com/opendevstack/ods-core/issues/509))
- adds missing property webhookproxy events and change namespace in Tailor file ([#553](https://github.com/opendevstack/ods-core/pull/553))
- Fetch shared lib from github per default instead of requiring "local" clone on bitbucket ([#518](https://github.com/opendevstack/ods-core/issues/518))
- Change default branch from production to master ([#523](https://github.com/opendevstack/ods-core/issues/523))
- Unify Jenkins image setup ([#544](https://github.com/opendevstack/ods-core/pull/544))
- Makefile should tag dockerhub images (scheduled) into respective image streams ([#545](https://github.com/opendevstack/ods-core/issues/545))
- Jenkins BuildConfig "from" inconsistent ([#482](https://github.com/opendevstack/ods-core/issues/482))
- Configure readable repos via ConfigMap ([#535](https://github.com/opendevstack/ods-core/pull/535))
- Avoid harcoding prov-cd namespace ([#531](https://github.com/opendevstack/ods-core/pull/531))
- Move opendevstack from current "global" CD OCP namespace to opendevstack/ods namespace ([#493](https://github.com/opendevstack/ods-core/issues/493))
- create-projects: Unkown path in Tailorfile ([#334](https://github.com/opendevstack/ods-core/issues/334))
- Use master branch of configuration ([#476](https://github.com/opendevstack/ods-core/issues/476))
- Update Nexus to 3.22.0 ([#460](https://github.com/opendevstack/ods-core/issues/460))
- Automate Nexus configuration ([#508](https://github.com/opendevstack/ods-core/pull/508))
- Update SonarQube to 8.2 ([#459](https://github.com/opendevstack/ods-core/issues/459))
- Automate SonarQube setup ([#488](https://github.com/opendevstack/ods-core/issues/488))
- Writable cache dir in Jenkins slave ([#496](https://github.com/opendevstack/ods-core/issues/496))
- Preserve immutable fields in Nexus/SonarQube config ([#453](https://github.com/opendevstack/ods-core/pull/453))
- Remove image trigger from Jenkins master instances / deployments ([#210](https://github.com/opendevstack/ods-core/issues/210)) ([#396](https://github.com/opendevstack/ods-core/issues/396))

### Fixed
- Log non-successful return code when triggering pipeline ([#694](https://github.com/opendevstack/ods-core/pull/694))
- Latest jenkins-master:v3.11 breaks ([#670](https://github.com/opendevstack/ods-core/issues/670))
- Fix provisioning app auth config in ods-core.env ([#704](https://github.com/opendevstack/ods-core/pull/704))
- ods-provision-app and others that pull opendevstackorg - do NOT refresh on change of latest ([#705](https://github.com/opendevstack/ods-core/issues/705))
- Webhook proxy does not update pipeline definition in case of repeated call with same name but different env / jenkinspipeline ([#710](https://github.com/opendevstack/ods-core/issues/710))
- setup repos syntax error ([#666](https://github.com/opendevstack/ods-core/issues/666))
- Makefile configure targets use host, not URL ([#678](https://github.com/opendevstack/ods-core/issues/678))
- /tests broken and on old version ([#636](https://github.com/opendevstack/ods-core/issues/636))
- amend DOCKER_REGISTRY setting in default config to use 'docker-registry.default.svc' ([#638](https://github.com/opendevstack/ods-core/issues/638))
- ods-setup - various edp in a box driven findings ([#625](https://github.com/opendevstack/ods-core/issues/625))
- failed to run script file: ods-jenkins-shared-library.groovy ([#316](https://github.com/opendevstack/ods-core/issues/316))
- fix bitbucketHost to bitbucketUrl ([#621](https://github.com/opendevstack/ods-core/pull/621))
- Jenkins Master does not specify CPU constraints ([#612](https://github.com/opendevstack/ods-core/issues/612))
- Jenkins becomes "unresponsive" and does not start new job runs ([#473](https://github.com/opendevstack/ods-core/issues/473))
- Fix "java.lang.UnsupportedOperationException" during init script ([#597](https://github.com/opendevstack/ods-core/pull/597))
- Sonarqube - updatecenter / marketplace does not use proxy ([#373](https://github.com/opendevstack/ods-core/issues/373))
- Nexus repo setup script missing in ods-core ([#423](https://github.com/opendevstack/ods-core/issues/423))
- ods-core/infrastructure-setup/ still contains rundeck setup ([#424](https://github.com/opendevstack/ods-core/issues/424))
- Not all params from configuration-sample are used anymore ([#376](https://github.com/opendevstack/ods-core/issues/376))
- Webhook Proxy does not run under jenkins serviceaccount ([#413](https://github.com/opendevstack/ods-core/issues/413))
- Jenkins runs out of memory and becomes unresponsive ([#412](https://github.com/opendevstack/ods-core/issues/412))
- CNES report plugin in base slave incompatible with ods-core SQ version ([#419](https://github.com/opendevstack/ods-core/issues/419))
- checkout-respositories.sh executes in sh instead of bash ([#397](https://github.com/opendevstack/ods-core/issues/397))
- webhook proxy - jenkins fails to fetch build in case branch name > 63chars ([#369](https://github.com/opendevstack/ods-core/issues/369))
- Download of sonar-scanner-cli fails ([#378](https://github.com/opendevstack/ods-core/issues/378))
- fix volume size and fix unresolved mirror errmsg on startup ([#639](https://github.com/opendevstack/ods-core/pull/639))
- Sonarqube 8.2 support - missing jacoco plugin ([#457](https://github.com/opendevstack/ods-core/issues/457))
- Use latest version (1.0.44) of openshift-sync plugin ([#461](https://github.com/opendevstack/ods-core/pull/461))
- Do not copy init.groovy.d files on initial boot ([#443](https://github.com/opendevstack/ods-core/issues/443))
- Restrict permissions of the default role ([#452](https://github.com/opendevstack/ods-core/issues/452))
- Better documentation, logging and env var handling ([#446](https://github.com/opendevstack/ods-core/pull/446))
- Move ODS config to Jenkins master ([#410](https://github.com/opendevstack/ods-core/pull/410))
- Ensure that pipeline name is not longer than 63 characters ([#405](https://github.com/opendevstack/ods-core/pull/405))
- Add missing PROV_APP_CROWD_URI param ([#384](https://github.com/opendevstack/ods-core/pull/384))
- Add missing SONAR_ADMIN_PASSWORD_B64 param ([#382](https://github.com/opendevstack/ods-core/pull/382))
- Use HTTPS in curl command ([#387](https://github.com/opendevstack/ods-core/pull/387))

### Removed
- remove inactive spring active profile property from prov app config map ([#64](https://github.com/opendevstack/ods-core/issues/648))
- Remove obsolete scripts from infrastructure-setup ([#618](https://github.com/opendevstack/ods-core/pull/618))
- removed owasp-dependency-check pvc and cli ([#556](https://github.com/opendevstack/ods-core/pull/556))

## [2.0] - 2019-12-13

### Added
- Add skopeo into Jenkins slave to move images ([#253](https://github.com/opendevstack/ods-core/issues/253))
- Single Tailor comparison script ([#207](https://github.com/opendevstack/ods-core/issues/207))
- Allow to specify project in build endpoint of webhook proxy ([#229](https://github.com/opendevstack/ods-core/issues/229))
- Make ODS image tag and Git Ref configurable ([#225](https://github.com/opendevstack/ods-core/issues/225))
- Grant image-puller rights on project-cd for project envs service accounts ([#293](https://github.com/opendevstack/ods-core/issues/293))
- Backup script for SonarQube ([#265](https://github.com/opendevstack/ods-core/issues/265))

### Changed
- Update Nexus to 3.19.1 ([#263](https://github.com/opendevstack/ods-core/issues/263))
- Update SonarQube to 7.9 and plugins to latest ([#249](https://github.com/opendevstack/ods-core/issues/249))
- Centralise configuration ([#219](https://github.com/opendevstack/ods-core/issues/219))
- Tag Jenkins images with ODS version ([#211](https://github.com/opendevstack/ods-core/issues/211))
- Move jenkins templates to ods-core ([#323](https://github.com/opendevstack/ods-core/issues/323))
- Replace Rundeck secure route checking with OpenShift job / Jenkins job ([#324](https://github.com/opendevstack/ods-core/issues/324))
- Improve Jenkins Dockerfiles ([#312](https://github.com/opendevstack/ods-core/issues/312))
- Update Tailor to 0.11.0 ([#290](https://github.com/opendevstack/ods-core/issues/290))

### Fixed
- Export script test if remote branch exists before during checkout ([#300](https://github.com/opendevstack/ods-core/pull/300))
- Airflow quickstarter TLS verification can fail ([#222](https://github.com/opendevstack/ods-core/issues/222))
- Secure route check should also look for reencrypt termination type ([#325](https://github.com/opendevstack/ods-core/issues/325))
- Invalid APP_DNS doesn't stop build at given step ([#298](https://github.com/opendevstack/ods-core/issues/298))
- Build endpoint does not update env params ([#237](https://github.com/opendevstack/ods-core/issues/237))
- Components previously deleted reappear in cloned environment ([#318](https://github.com/opendevstack/ods-core/issues/318))

### Removed
- Removal of Crowd HTTP basic auth proxy related shared images ([#215](https://github.com/opendevstack/ods-core/issues/215))
- Removal of Airflow related shared images ([#289](https://github.com/opendevstack/ods-core/issues/289))

## [1.2.0] - 2019-10-10

### Added

- Add Multirepo / rm jenkins library and jenkins shared build library as globals lib into jenkins ([#146](https://github.com/opendevstack/ods-core/issues/146))
- Add support for SonarQube scanning to Golang quickstarter ([#190](https://github.com/opendevstack/ods-core/issues/190))
- Feature/platform jenkins mro sharedlib & build shared lib configuration ([#148](https://github.com/opendevstack/ods-core/issues/148))
- Webhook Proxy: Use Go template to render pipeline config ([#133](https://github.com/opendevstack/ods-core/issues/133))
- Jenkins webhook proxy should create pipeline based on HTTP/ params ([#80](https://github.com/opendevstack/ods-core/issues/80))

### Changed

- Update Tailor in jenkins-slave-base to the latest version ([#193](https://github.com/opendevstack/ods-core/issues/193))
- Add mro / rm jenkins library as global lib into jenkins ([#146](https://github.com/opendevstack/ods-core/issues/146))
- Remove project param from webhook proxy ([#162](https://github.com/opendevstack/ods-core/issues/162))
- Update Jenkins plugin credentials-binding to 1.18 ([#141](https://github.com/opendevstack/ods-core/issues/141))
- Update OpenResty version ([#149](https://github.com/opendevstack/ods-core/issues/149))
- Sonarqube image should support alternate download of Developer edition for commercial use ([#121](https://github.com/opendevstack/ods-core/issues/121))

### Fixed

- Prov App cannot be build through webhook proxy anymore ([#188](https://github.com/opendevstack/ods-core/issues/188))
- Webhook proxy /build does not work in case repository has enabled bb webhook proxy ([#174](https://github.com/opendevstack/ods-core/issues/174))
- Jenkins Master not able to access Repos on self-signed Bitbucket instances ([#167](https://github.com/opendevstack/ods-core/issues/167))
- Webhook Proxy Bad Request handling ([#154](https://github.com/opendevstack/ods-core/issues/154))


## [1.1.0] - 2019-05-28

### Added

- `GIT LFS` enabled and installed on the `jenkins-slave-base` ([#76](https://github.com/opendevstack/ods-core/issues/76))
- `travis build` addition for webhook proxy ([#64](https://github.com/opendevstack/ods-core/issues/64))
- Scripted Nexus setup ([#42](https://github.com/opendevstack/ods-core/issues/42))
- Webhook Proxy: Allow to protect all branches or branches with certain prefix ([#55](https://github.com/opendevstack/ods-core/issues/55))
- Add tailor CLI to Jenkins base slave ([#62](https://github.com/opendevstack/ods-core/issues/62))
- Add Jenkins slave `nodejs10-angular`

### Changed

- `jenkins-slave-base`'s FROM is configurable now - to ensure pickup of the right OC delivered version  ([#88](https://github.com/opendevstack/ods-core/issues/88))
- [`shared-images/nginx-authproxy-crowd`](shared-images/nginx-authproxy-crowd) is based on the `openresty shared image` rather than a from scratch debian build
- Oracle Java role not required anymore ([#40](https://github.com/opendevstack/ods-core/issues/40))

### Fixed

- SQ build fails: mkdir /opt mkdir: can't create directory '/opt': File exists ([#81](https://github.com/opendevstack/ods-core/issues/76))
- OC pipelines not in sync with Jenkins: custom fix openshift Jenkins plugin copied to plugins until it is not officially released/provided ([#86](https://github.com/opendevstack/ods-core/issues/86))
- Copy files in `init.groovy.d` during boot from image to volume ([#97](https://github.com/opendevstack/ods-core/issues/97))
- Prevents builds from being orphaned ([#72](https://github.com/opendevstack/ods-core/issues/72))

## [1.0.2] - 2019-04-02

### Fixed

- SQ build fails: mkdir /opt mkdir: can't create directory '/opt': File exists ([#81](https://github.com/opendevstack/ods-core/issues/76))

## [1.0.1] - 2019-01-25

### Fixed
- Wrong ticket number extracted if branch contains multiple numbers ([#71](https://github.com/opendevstack/ods-core/pull/71))


## [1.0.0] - 2018-12-03

### Added

- `jenkins-slave-base` can be built on either centos7 or rhel7 configurable via buildconfig (#5)
- Nexus also contains a backup pvc (for the backup of db task)
- Jenkins webhook proxy to proxy webhooks and manage pipelines (#45)

### Changed
- `jenkins-slave-base` now grabs root ca to provide to all other slaves (including rundeck's OC container) (#18, #20)
- Upgrade of Sonarqube to latest 7.3 (#32)
- Make storage class and provisioner configurable (#36)

### Fixed
- Secrets for authproxy container (in shared images) was missing (#6)
- Email sendout (#45)
- Set Jenkins URL during initialization (#52)


## [0.1.0] - 2018-07-27

Initial release.
