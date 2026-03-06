import Map "mo:core/Map";
import Text "mo:core/Text";
import Array "mo:core/Array";
import Order "mo:core/Order";

actor {
  type ContactInquiry = {
    name : Text;
    email : Text;
    phone : Text;
    message : Text;
  };

  module ContactInquiry {
    public func compareByEmail(a : ContactInquiry, b : ContactInquiry) : Order.Order {
      Text.compare(a.email, b.email);
    };
  };

  let contacts = Map.empty<Text, ContactInquiry>();

  public shared ({ caller }) func submitContactInquiry(name : Text, email : Text, phone : Text, message : Text) : async () {
    let inquiry : ContactInquiry = {
      name;
      email;
      phone;
      message;
    };
    contacts.add(email, inquiry);
  };

  public query ({ caller }) func getAllContacts() : async [ContactInquiry] {
    contacts.values().toArray();
  };

  public query ({ caller }) func getAllContactsByEmail() : async [ContactInquiry] {
    contacts.values().toArray().sort(ContactInquiry.compareByEmail);
  };
};
