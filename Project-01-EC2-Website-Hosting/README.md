# Hosting a company website on Amazon EC2

This lab serves a static page with Nginx on Amazon Linux 2023. A private Amazon Machine Image (AMI) captures the configured server for a second deployment.

```mermaid
flowchart LR
  Browser -->|HTTP 80| A[EC2 with Nginx]
  Admin -->|SSH 22 from trusted IP| A
  A -->|Create image| B[Private AMI]
  B -->|Launch| C[Second EC2 instance]
```

## Deploy from the AWS Console

1. In EC2, launch an Amazon Linux 2023 t3.micro in a public subnet with a public IPv4 address, an encrypted 8 GiB gp3 volume and a key pair. Keep the private key outside this repository.
2. Allow inbound TCP 80 from the internet for the demo. Restrict SSH on TCP 22 to your own public IP (/32). Use only public sample content over HTTP.
3. Paste the entire user-data.sh file into Advanced details → User data. Leave the base64 checkbox unchecked. Launch and wait for initialization.
4. Visit the instance over HTTP. After connecting over SSH, verify the service and page with the commands below.

```bash
sudo cloud-init status --wait
systemctl is-enabled nginx
systemctl is-active nginx
curl -fsS http://localhost/
```

If startup fails, inspect /var/log/cloud-init-output.log. If localhost works but the browser times out, check the public address, route to the internet gateway and inbound HTTP rule.

## Update and reproduce

Edit index.html and run `bash build.sh > user-data.sh` from the repository before committing. This packages the page for new instances. For an existing server, back up the current page outside the web root before replacing /usr/share/nginx/html/index.html. Restore the backup if validation fails.

## Test the image

Select the source instance → Actions → Image and templates → Create image. Keep the image private and allow a reboot during a maintenance window. Once available, launch a second instance from the AMI with the same security group and an empty User Data field. Compare `sha256sum /usr/share/nginx/html/index.html` on both hosts before editing either copy. Visit both public addresses to confirm the page loads independently.

## Costs and cleanup

Compute, public IPv4, EBS volumes and snapshots may incur charges. After the lab, terminate unneeded instances, check for leftover volumes, deregister unused AMIs and remove their unneeded snapshots. Retain any resources needed for later labs.
