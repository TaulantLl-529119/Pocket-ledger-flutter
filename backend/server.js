// Simple practice backend — mirrors the pattern used in the main BudgetWise project,
// but kept intentionally small since this was a learning exercise.

const express = require('express');
const cors = require('cors');

const app = express();
app.use(cors());
app.use(express.json());

// In-memory storage (no database needed for a practice app)
let expenses = [];

// GET all expenses
app.get('/expenses', (req, res) => {
  res.json(expenses);
});

// POST a new expense
app.post('/expenses', (req, res) => {
  const { description, amount } = req.body;

  if (!description || !amount) {
    return res.status(400).json({ error: 'description and amount are required' });
  }

  const expense = {
    id: Date.now().toString(),
    description,
    amount: Number(amount),
    createdAt: new Date().toISOString(),
  };

  expenses.push(expense);
  res.status(201).json(expense);
});

// DELETE an expense
app.delete('/expenses/:id', (req, res) => {
  const { id } = req.params;
  const index = expenses.findIndex((e) => e.id === id);

  if (index === -1) {
    return res.status(404).json({ error: 'Expense not found' });
  }

  expenses.splice(index, 1);
  res.json({ message: 'Expense deleted' });
});

const PORT = 3001;
app.listen(PORT, () => {
  console.log(`Practice backend running on http://localhost:${PORT}`);
});
