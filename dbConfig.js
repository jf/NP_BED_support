const dbConfig = {
  server:   'db',

  user:     'sa',
  password: process.env.MSSQL_SA_PASSWORD,
  database: 'NPBookstore',

  options: {
    trustServerCertificate: true, // local development
  },
};

module.exports = dbConfig;
