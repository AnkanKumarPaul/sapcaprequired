const cds = require('@sap/cds');
const log = cds.log();
module.exports = function (srv) {
    srv.after('READ', 'Books', each => {

        log.info('Read event triggered');

        if (each.stock < 50) {
            log.warn('Stock is low for book ID ${each.id}');
            each.status = 'Stock less than 50';
        }
    });

    srv.before('CREATE', 'Books', async (req) => {

        // const { Book } = cds.data;
        // const { id, title } = req.data;
        // const db = srv.transactions('req');

        // let { Books } = srv.entities;

        // console.log("Books into after update", JSON.stringify(Books));

        log.info('Create event triggered');

        const { id, title } = req.data;

        if (!title) {
            log.error('Book Title is missing.');
            req.error(400, 'Title is required');
        }
    })
}
