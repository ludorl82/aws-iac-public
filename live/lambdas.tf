# Phase 6b: the lambdas imported in phase 6 and their trigger plumbing.
#
# NOTHING LEFT HERE: every phase-6 lambda has been deleted. The ones still in
# the account (deadman-switch, numeriseur-processor) are written from scratch
# in deadman.tf and numeriseur.tf, with their code managed.
#
#   - DELETED 2026-07-27: PrendreInstantanes / PurgerInstantanes (python2.7,
#     last ran 2023-11), their BackupQuotidien rule + targets + invoke
#     permissions, and RoleBackup. The EBS snapshots they took were superseded
#     by the homelab-backups pipeline.
#   - DELETED 2026-12-07: add_object_url / del_object_url (shrt.example short-URL
#     writers, python3.7, driven by SSM Parameter Store change events, rules
#     DISABLED and no invocation for months), their add/del_object_url_rule
#     rules + targets + invoke permissions, and short_url_lambda_iam with its
#     two policies. The shrt.example bucket, zone and CloudFront distribution stay:
#     existing short URLs keep resolving, nothing creates new ones.
#   - DELETED 2026-12-07: AjouterIpsCloudfront (python3.10, Amazon's 2018
#     sample). Amazon's AmazonIpSpaceChanged SNS topic (us-east-1, account
#     210987654321) invoked it ~247 times a month to sync CloudFront ranges
#     into security groups tagged Name=cloudfront_{g,r}_http{,s} +
#     AutoUpdate=true. No group in the account carries those tags, so every
#     run logged "Found 0 ... to update" and changed nothing. Removed with it:
#     the SNS subscription, the invoke permission, RoleCloudFrontIps and
#     tpp-cloudfront-ips.
