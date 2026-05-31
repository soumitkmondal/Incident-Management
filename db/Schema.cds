using { cuid, managed, sap.common.CodeList } 
from '@sap/cds/common';

namespace sap.capire.incidents;

entity Incidents: cuid,managed {
    customer: Association to Customers;
    title: String@title: 'Title';
    urgency: Association to Urgency default 'M';
    Status: Association to Status default 'M';
    conversation: Composition of many{

        key ID : UUID;
        timestamp : type of managed : createdAt;
        author : type of managed : createdBy;
        message : String;  

    };
}

entity Customers : managed{
    key ID : String;
    firstName : String;
    lastName : String;
    name : String = trim(firstName || ' ' || lastName);
    email : EMailAddress;
    phoneNumber : phoneNumber;
    incidents : Association to many Incidents 
                on incidents.customer = $self;
    creditCardNo : String(16) @assert.format : '^[1-9]\d{15}$';
    address : Composition of many Addresses 
              on address.customer = $self;
}

entity Addresses : cuid, managed {
    customer : Association to Customers;
    street : String;
    city : String;
    country : String;
}

entity Status : CodeList{
      key code        : String enum {
        new = 'N';
        assigned = 'A';
        in_process = 'I';
        on_hold = 'H';
        resolved = 'R';
        closed = 'C';
      };
      criticality : Integer;
}

entity Urgency: CodeList {
    key code : String enum {
        high = 'H';
        medium = 'M';
        low  = 'L';
    };
}

type EMailAddress : String;
type phoneNumber : String;