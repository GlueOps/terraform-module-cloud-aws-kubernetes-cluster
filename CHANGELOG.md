# Changelog

## [0.57.0](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/compare/v0.56.0...v0.57.0) (2026-12-22)


### ⚠ BREAKING CHANGES

* `iam_role_external_id` is now required. Generate a UUID for each AWS account and set it when you upgrade; a role that doesn't require an external ID yet ignores it. Follow "Upgrade from v0.56.0 or older" in the README.

### Features

* require an external ID to assume the IAM role ([#515](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/515)) ([49fde1d](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/49fde1d58ab0d36c85595330c807a31df8a96e78))

## [0.56.0](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/compare/v0.55.0...v0.56.0) (2026-12-10)


### Features

* **deps:** update dependency glueops/codespaces to v0.171.0 ([#462](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/462)) ([bee506c](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/bee506c6552812ef3655126d2de99c6427f85f54))


### Bug Fixes

* pin provider versions to the versions captains use today ([#463](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/463)) ([2c5d02f](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/2c5d02f31a497d86eba9185eb70d38c001d1b892))

## [0.55.0](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/compare/v0.54.0...v0.55.0) (2026-11-03)


### Features

* **deps:** update dependency glueops/codespaces to v0.164.0 ([#447](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/447)) ([c6d8b89](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/c6d8b8908de9a165b4d01247e1d5977e411779df))

## [0.54.0](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/compare/v0.53.0...v0.54.0) (2026-11-02)


### Features

* **deps:** update dependency aws-ebs-csi-driver to v1.67.2-eksbuild.1 ([#444](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/444)) ([51cc496](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/51cc49653bfb239ed632c8b33f5aff4f29cc0369))
* **deps:** update dependency glueops/codespaces to v0.163.0 ([#446](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/446)) ([f64facd](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/f64facd518fadf57e55697d329d5a91d2600053e))
* update ami versions ([#445](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/445)) ([44b491b](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/44b491b8f698af9c61f2b0029917b5d077b6eb39))


### Bug Fixes

* nuke.yaml logic ([#439](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/439)) ([991e307](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/991e307c1a2d2ad98dec419eefc96b79d5ad41ef))


### Dependencies

* update dependency coredns to v1.14.7-eksbuild.22 ([#442](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/442)) ([87e5324](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/87e53241d14b490d77d4627df3a004ca9f60b051))
* update dependency kube-proxy to v1.35.3-eksbuild.62 ([#443](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/443)) ([aa588b1](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/aa588b17f87c9471360af8aba2375f660c0660d2))
* update docker/setup-buildx-action digest to f87e599 ([#437](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/437)) ([e2e5071](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/e2e50715a95b39d22ca3d07ef07da16468b2aa71))

## [0.53.0](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/compare/v0.52.0...v0.53.0) (2026-10-16)


### Features

* update eks and addons versions to be compatible 1.35 ([#431](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/431)) ([80455a5](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/80455a596a4aa294a39e067fb3357a14352b6a7f))

## [0.52.0](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/compare/v0.51.0...v0.52.0) (2026-09-18)


### Features

* update versions (tenatively last update before 1.35) ([#433](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/433)) ([650340f](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/650340f66d64690724ec23fb53431193e8bc799a))

## [0.51.0](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/compare/v0.50.0...v0.51.0) (2026-08-07)


### Features

* update eks versions ([#421](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/421)) ([061314f](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/061314fd58a27579fd17ea7db9d3726e9a649bb2))
* update glueops/codespaces to v0.146.0 #minor ([#406](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/406)) ([ad8cd14](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/ad8cd143d4d2be221f5d060061d8ef449b357e8d))
* update glueops/codespaces to v0.155.1 #minor ([#420](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/420)) ([07835cc](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/07835ccb1607853d7c6701a5745a052ee4c4d6c2))


### Miscellaneous Chores

* add Apache-2.0 LICENSE ([#419](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/419)) ([b8d4739](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/b8d4739ce21c2e4998fd4c1a626729cd2e5edeb0))
* **fallback:** update actions/checkout ([#412](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/412)) ([9e1cd45](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/9e1cd453cc49612da0962ce94ef9dedba7cc2901))
* **fallback:** update docker/setup-buildx-action ([#405](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/405)) ([10fb35d](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/10fb35d021c80196b5e66070db563f6a06e0d4ce))

## [0.50.0](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/compare/v0.49.0...v0.50.0) (2026-07-02)


### Features

* update cloudposse modules — vpc 3.0.0, dynamic-subnets 3.1.1, eks-node-group 3.4.0 ([#395](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/395)) ([9fed58d](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/9fed58d7cb0383fdaa32ae5cac2cfa263831c2c4))
* update glueops/codespaces to v0.145.0 #minor ([#393](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/393)) ([f4dc5a5](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/f4dc5a5179f5f71efd0b8b84408b038de2df2623))
* update versions ([#404](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/404)) ([fefab9b](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/fefab9bcdf494daa3e0fa9495c6529711d064348))


### Miscellaneous Chores

* delete unused PR checklist file ([fefab9b](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/fefab9bcdf494daa3e0fa9495c6529711d064348))
* **fallback:** update actions/checkout ([#389](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/389)) ([608299d](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/608299d2c606f294fa4c55c5ce7d1c89316b448c))


### Continuous Integration

* add release-please ([#402](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/issues/402)) ([d93c4f9](https://github.com/GlueOps/terraform-module-cloud-aws-kubernetes-cluster/commit/d93c4f93a7077c198631be353b42957f711bc8b7))
