## Poly system access commands ran:

Step 1 — on each GPU node, create the poly user

Run this on:

l4-360-us-west-or-1

l40s-180-us-west-or-1

l40s-90-us-west-or-1

sudo adduser --disabled-password --gecos "" poly
sudo usermod -aG docker poly
sudo mkdir -p /home/poly/.ssh
sudo chmod 700 /home/poly/.ssh
sudo chown -R poly:poly /home/poly/.ssh
id poly
groups poly

That gives you the user and Docker access.
Do not do sudoers yet. One bite at a time.

Step 2 — on your laptop, inspect your current SSH setup first

Before making a new key, check what you already have.

ls -la ~/.ssh
sed -n '1,220p' ~/.ssh/config 2>/dev/null

If you already have a sane config and a key you want to reuse, we use it.
If not, we make a dedicated Polymorph key next.

Step 3 — on your laptop, make a dedicated key only if needed

Use a separate key for this, cleaner and less cursed.

ssh-keygen -t ed25519 -f ~/.ssh/poly_tailscale -C "poly@tailscale"
Step 4 — add your public key to each GPU node

Show the key:

cat ~/.ssh/poly_tailscale.pub

Then on each GPU node:

sudo bash -c 'cat >> /home/poly/.ssh/authorized_keys' 

Paste the pubkey, then press Enter, then Ctrl-D.

Then fix perms:

sudo chmod 600 /home/poly/.ssh/authorized_keys
sudo chown poly:poly /home/poly/.ssh/authorized_keys
Step 5 — test direct SSH over Tailscale IP first

From your laptop, using the IPs shown in your screenshot:

ssh -i ~/.ssh/poly_tailscale poly@100.83.254.6
ssh -i ~/.ssh/poly_tailscale poly@100.79.252.28
ssh -i ~/.ssh/poly_tailscale poly@100.94.41.113

Those appear to be:

l4-360-us-west-or-1 → 100.83.254.6

l40s-180-us-west-or-1 → 100.79.252.28

l40s-90-us-west-or-1 → 100.94.41.113

based on your Tailscale screenshot. If any of those changed, trust the dashboard, not my eyeballs. Screenshot OCR is a goblin.

Step 6 — only after that, add SSH aliases to your existing config

Append something like this to ~/.ssh/config:

Host l4-360
  HostName 100.83.254.6
  User poly
  IdentityFile ~/.ssh/poly_tailscale
  IdentitiesOnly yes

Host l40s-180
  HostName 100.79.252.28
  User poly
  IdentityFile ~/.ssh/poly_tailscale
  IdentitiesOnly yes

Host l40s-90
  HostName 100.94.41.113
  User poly
  IdentityFile ~/.ssh/poly_tailscale
  IdentitiesOnly yes

Then test:

ssh l4-360
ssh l40s-180
ssh l40s-90
