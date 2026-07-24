namespace my.orders;

entity Orders {
    key OrderNo       : String(10);
        CustomerNo    : String(20);
        Channel       : String(10);
        OrderQuantity : Integer;
        GroupNo       : Integer;
}

entity Products {
    key Productid   : Integer;
        ProductName : String(20);
        Price       : Decimal(9, 2);
        Reviews     : Integer;
        Stock       : Integer;
}
