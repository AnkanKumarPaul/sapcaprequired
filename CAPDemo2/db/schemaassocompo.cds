namespace association;

entity Authors {
    key Id                 : Integer;
        FirstName          : String(50);
        LastName           : String(50);
        virtual TotalBooks : Integer;
}

entity Books {
    key BookId    : Integer;
        BookTitle : String(50);
        Author_Id : Integer;
// Association to Authors;
}
