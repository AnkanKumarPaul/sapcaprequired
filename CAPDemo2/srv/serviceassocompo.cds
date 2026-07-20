using {association as my} from '../db/schemaassocompo.cds';

service CatlogService @(path: '/browse') {
    entity Authors as
        select from my.Authors {
            *
        };

    entity Books   as
        select from my.Books {
            *
        };
}
