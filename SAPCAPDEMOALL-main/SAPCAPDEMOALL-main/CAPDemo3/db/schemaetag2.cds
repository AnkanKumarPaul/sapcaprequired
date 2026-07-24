// namespace acc.com.odataproj;
namespace com.acc.etagproj;

entity BusinessPartner{
    key id: Integer;
        name:String;
        species:String;
        food: String;
        @odata.etag
        version: Integer;
}