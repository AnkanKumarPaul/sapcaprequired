using {my.bookshop as my} from '../db/data.models';

service CatalogService @(path: '/CatalogService')@(requires: 'authenticated-user') {

  @(restrict: [
    {
      grant: 'READ',
      to   : 'BookViewer'
    },
    {
      grant: [
        'READ',
        'CREATE',
        'UPDATE',
        'DELETE'
      ],
      to   : 'BookAdmin',

      where: 'ID = $user.BookIdAttribute'
    }
  ])
  entity Books as projection on my.Books;
}
