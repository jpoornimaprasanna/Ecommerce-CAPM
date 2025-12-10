using app.e_commerce from '../db/demo';

service ECommerceService {

    // === Category and Product Services ===
    entity Categories        as projection on e_commerce.Categories;
    entity Products          as projection on e_commerce.Products;

    // === Customer and Order Services ===
    entity Customers         as projection on e_commerce.Customers;
    entity Orders            as projection on e_commerce.Orders;
    entity OrderItems        as projection on e_commerce.OrderItems;

    // === Supporting Entities ===
    entity Discounts         as projection on e_commerce.Discounts;
    entity Payments          as projection on e_commerce.Payments;
    entity ShippingAddresses as projection on e_commerce.ShippingAddresses;

}
