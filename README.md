# support repo for BED Oct26 at Ngee Ann Polytechnic

Use this to help kick-start a development environment for your class; or just use the files under `support_files/`


## WARNING

_Do NOT edit the following files unless you know what you are doing!:_
- `.devcontainer/*`
- `dbConfig.js` _(the values are set up correctly already)_
- `seed_database.sh`
- `support_files/*`
- `test_db_connection.js`


## Usage


### Kick-start Development environment

This repo provides a way for you to kick-start your development environment, _without getting bogged down too much<sup>1</sup> with local setup / SQL Server issues_.

<sup>1</sup> Depending on which option you pick: you can choose to use [GitHub Codespaces](https://github.com/features/codespaces) (in which case you don't really need to install anything); **OR** choose to use the VS Code you have already on your system (make sure you install the [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)! as well as a Docker engine ([Docker Desktop](https://www.docker.com/products/docker-desktop/) will work just fine)). _In both cases, an independent, **isolated**, behind-the-scenes (based on a technology called [containerization](https://cloud.google.com/discover/what-is-containerization)) SQL Server is set up and configured for you. **No management issues; no login issues.**_

Whichever option you choose, your first steps are the same after you get access to the VS Code terminal:
1. create the `NPBookstore` database, and seed it with initial seed data: run `/NP_BED_Starter/seed_database.sh` at the terminal
1. install dependencies to the `node_modules/` folder: run `npm install` at the terminal
1. test that it is possible to connect to the database from code: `node test_db_connection.js`


### `support_files/*`

`support_files/` contains a number of support files:
- `NPBookstore_Setup.sql`: SQL file used by `/NP_BED_Starter/seed_database.sh` to (re)create the `NPBookstore` database, and (re)seed it with initial seed data
- `s6-reset.sql`
- `s6-checkpoints.postman_collection.json`: Postman collection for testing your code
- `Bruno_collection/`: the equivalent of `s6-checkpoints.postman_collection.json`, but for [Bruno](https://www.usebruno.com)
