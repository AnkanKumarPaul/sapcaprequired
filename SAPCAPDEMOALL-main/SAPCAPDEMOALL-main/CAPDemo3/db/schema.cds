namespace sap.localhost.newsintranet;

entity News {
    key ID         : Integer;
        news_title : localized String(200);
        news_body  : localized String;

        @odata.etag
        editedAt   : Timestamp
}