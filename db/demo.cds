namespace app.e_commerce;

using { managed, Currency, Country} from '@sap/cds/common';

type string50  : String(50);
type string100 : String(100);
type string200 : String(200);
type string500 : String(500);

// ====================
//  Category Entity
// ====================
entity Categories {
    key id : UUID;
    name : string50;
    description : string200;
    Products : Association to many Products on Products.category = $self;
}

// ====================
//  Product Entity
// ====================
entity Products : managed {
    key id : UUID;
    name : string100;
    description : string500;
    price : Decimal(10,2);
    currency : Currency;
    stock : Integer;
    category : Association to Categories;
    discount : Association to Discounts;
    image_url : String(255);
    Orders : Association to many OrderItems on Orders.product = $self;
}
// ====================
//  Customer Entity
// ====================
entity Customers : managed {
    key id : UUID;
    first_name : string50;
    last_name : string50;
    email : String(100);
    phone : String(20);
    country : Country;
    shippingAddress : Association to ShippingAddresses;
    Orders : Association to many Orders on Orders.customer = $self;
}

// ====================
//  Orders Entity
// ====================
entity Orders : managed {
    key id : UUID;
    order_date : DateTime;
    total_amount : Decimal(10,2);
    currency : Currency;
    status : String(20);         // e.g. "Pending", "Shipped", "Delivered"
    customer : Association to Customers;
    shippingAddress : Association to ShippingAddresses;
    payment : Association to Payments;
    items : Composition of many OrderItems on items.order = $self;
}

// ====================
//  Order Items Entity
// ====================
entity OrderItems {
    key id : UUID;
    quantity : Integer;
    price : Decimal(10,2);
    product : Association to Products;
    order : Association to Orders;
}

// ====================
//  Discounts Entity
// ====================
entity Discounts : managed {
    key id : UUID;
    code : string50;
    description : string200;
    discount_percent : Decimal(5,2);
    valid_from : Date;
    valid_to : Date;
    active : Boolean;
}

// ====================
//  Payment Entity
// ====================
entity Payments : managed {
    key id : UUID;
    payment_mode : String(20);      // e.g. "Credit Card", "UPI", "COD"
    transaction_id : String(50);
    amount_paid : Decimal(10,2);
    payment_date : DateTime;
    status : String(20);            // e.g. "Success", "Pending", "Failed"
    order : Association to Orders;
}

// ====================
//  Shipping Address Entity
// ====================
entity ShippingAddresses : managed {
    key id : UUID;
    full_name : string100;
    address_line1 : string100;
    address_line2 : string100;
    city : string50;
    state : string50;
    postal_code : String(10);
    country : Country;
    phone : String(20);
    Customers : Association to many Customers on Customers.shippingAddress = $self;
    Orders : Association to many Orders on Orders.shippingAddress = $self;
}
