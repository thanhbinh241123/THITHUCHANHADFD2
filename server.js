const express = require('express');
const cors = require('cors');

const app = express();
app.use(cors());

const PORT = 3000;

const products = [
  { id: 1, title: "Black Winter Jacket", image: "https://via.placeholder.com/150", price: 99, star: 4.5, quantity: 10 },
  { id: 2, title: "Jordan Shoes", image: "https://via.placeholder.com/150", price: 199, star: 4.8, quantity: 5 },
  { id: 3, title: "Flare Dress", image: "https://via.placeholder.com/150", price: 149, star: 4.2, quantity: 8 }
];

// API get all products
app.get('/products', (req, res) => {
  res.json(products);
});

// API search products
app.get('/products/search', (req, res) => {
  const q = req.query.q.toLowerCase();
  const result = products.filter(p =>
    p.title.toLowerCase().includes(q)
  );
  res.json(result);
});

app.listen(PORT, () => {
  console.log(`Server running at http://localhost:${PORT}`);
});