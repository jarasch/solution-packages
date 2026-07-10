CREATE (a1:Account {accountNumber: 1})
CREATE (a2:Account {accountNumber: 2})
CREATE (a3:Account {accountNumber: 3})
CREATE (a4:Account {accountNumber: 4})

CREATE (a1)-[:PERFORMS]->(:Transaction {
  transactionId: "TXN001",
  amount: 1000,
  currency: "gbp",
  date: datetime() - duration({days: 3})
})-[:BENEFITS_TO]->(a2)

CREATE (a2)-[:PERFORMS]->(:Transaction {
  transactionId: "TXN002",
  amount: 900,
  currency: "gbp",
  date: datetime() - duration({days: 2})
})-[:BENEFITS_TO]->(a3)

CREATE (a3)-[:PERFORMS]->(:Transaction {
  transactionId: "TXN003",
  amount: 810,
  currency: "gbp",
  date: datetime() - duration({days: 1})
})-[:BENEFITS_TO]->(a4)

CREATE (a4)-[:PERFORMS]->(:Transaction {
  transactionId: "TXN004",
  amount: 729,
  currency: "gbp",
  date: datetime()
})-[:BENEFITS_TO]->(a1);
