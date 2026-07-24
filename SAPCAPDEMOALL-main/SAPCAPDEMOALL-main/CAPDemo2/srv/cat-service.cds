using { my.orders as db } from '../db/schema';

service OrdersService {

    entity Orders as projection on db.Orders;

    entity Products as projection on db.Products;

}