#!/bin/bash
yum update -y
yum install httpd -y
systemctl start httpd
systemctl enable httpd

cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>EcoStay | Sustainable Resorts</title>
  <style>
    body { font-family: Arial; margin:0; background:#f4f4f4; }
    header { background:#2e7d32; color:white; padding:20px; text-align:center; }
    section { padding:20px; }
    .card { background:white; padding:15px; margin:10px 0; border-radius:5px; }
    footer { background:#333; color:white; text-align:center; padding:10px; }
  </style>
</head>
<body>

<header>
  <h1>EcoStay Resorts</h1>
  <p>Luxury stays with zero carbon footprint 🌱</p>
</header>

<section>
  <div class="card">
    <h2>Forest View Villa</h2>
    <p>₹6,999 / night</p>
  </div>

  <div class="card">
    <h2>Ocean Breeze Suite</h2>
    <p>₹8,999 / night</p>
  </div>

  <div class="card">
    <h2>Mountain Retreat</h2>
    <p>₹5,499 / night</p>
  </div>
</section>

<footer>
  <p>© 2026 EcoStay | Book Green, Live Clean</p>
</footer>

</body>
</html>
EOF

