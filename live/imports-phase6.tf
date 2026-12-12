# Import blocks for phase 6. Only the EC2 instance remains: every lambda
# imported here, with its trigger plumbing, has since been deleted (snapshot
# pipeline 2026-07-27; shrt.example writers and AjouterIpsCloudfront 2026-12-07 —
# see lambdas.tf), and its import blocks went with it.

import {
  to = aws_instance.aws_node
  id = "i-0aaaaaaaaaaaaaaa1"
}
