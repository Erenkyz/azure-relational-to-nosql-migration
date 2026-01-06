SELECT 
  l.LoanID AS id,
  l.LoanID AS loanNumber,
  l.LoanDate AS loanDate,
  l.DueDate AS dueDate,
  l.ReturnDate AS returnDate,
  l.Status AS status,
  m.FirstName + ' ' + m.LastName AS fullName,
  m.Email AS memberEmail,
  m.Phone AS memberPhone,
  m.JoinDate AS membershipSince,
  (
    SELECT 
      b.Title,
      b.Author,
      b.ISBN,
      b.Category,
      li.Quantity
    FROM LoanItems li
    JOIN Books b ON li.BookID = b.BookID
    WHERE li.LoanID = l.LoanID
    FOR JSON PATH
  ) AS borrowedBooks
FROM Loans l
JOIN Members m ON m.MemberID = l.MemberID
FOR JSON PATH, WITHOUT_ARRAY_WRAPPER