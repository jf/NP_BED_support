# support repo for BED Oct26 at Ngee Ann Polytechnic

Use this to help kick-start a development environment for your class; or just use the files under `support_files/`


## WARNING

> [!WARNING]
> _Do NOT edit the following files unless you know what you are doing!:_
> - `.devcontainer/*`
> - `dbConfig.js` _(the values are set up correctly already)_
> - `seed_database.sh`
> - `support_files/*`
> - `test_db_connection.js`


## Table of Contents

* [Kick-start Development Environment](#kick-start-development-environment)
  * [Options (pick ONE!)](#options-pick-one)
    * [Special Note for VS Code on the Mac!](#special-note-for-vs-code-on-the-mac)
  * [Usage](#usage)
    * [First Steps](#first-steps)
	* [How To Connect (to your app and database)](#how-to-connect-to-your-app-and-database)
* [support_files/*](#support_files)



## Kick-start Development environment


### Options (pick ONE!)

This repo provides a way for you to kick-start your development environment, _without getting bogged down too much<sup>1</sup> with local setup / SQL Server issues_.

> [!NOTE]
<sup>1</sup> Depending on which option you pick: you can choose to use a [GitHub codespace](https://github.com/features/codespaces) (an online IDE; in which case you don't really need to install anything); **OR** choose to use the VS Code you have already on your system (make sure you install the [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)! as well as a Docker engine ([Docker Desktop](https://www.docker.com/products/docker-desktop/) will work just fine)). _In both cases, an independent, **isolated**, behind-the-scenes (based on a technology called [containerization](https://cloud.google.com/discover/what-is-containerization)) SQL Server is set up and configured for you. **No management issues; no login issues.**_

#### Special Note for VS Code on the Mac!

If you are choosing to use VS Code as installed on your system AND you are using a Mac, you will need to start your VS Code like this from the terminal:
```
BUILDX_BAKE_ENTITLEMENTS_FS=0 /Applications/Visual\ Studio\ Code.app/Contents/MacOS/Code
```


### Usage

#### First Steps

Whichever option you choose (see [Options (pick ONE!)](#options-pick-one)), your first steps are the same after you get access to the VS Code terminal:
1. create the `NPBookstore` database, and seed it with initial seed data: run `/NP_BED_Starter/seed_database.sh` at the terminal
1. install dependencies to the `node_modules/` folder: run `npm install` at the terminal
1. test that it is possible to connect to the `NPBookstore` database from code: `node test_db_connection.js`

#### How To Connect (to your app and database)

How you connect will depend on [whether you are using the GitHub codespace, or "VS Code on your system" option](#options-pick-one).

_IF you're using a GitHub codespace_: in order for you to be able to use a HTTP client (like Postman) to test your app, your app will need to be publicly-accessible over the internet. This repo is already configured for that; see the Ports tab (beside the `Terminal` tab) for the hostname to use to reach your app. If you would like to connect to your database (to run SQL queries, for example), you will need to use the SQL Server VS Code extension that's already installed in your codespace (see `dbConfig.js` for the info you will need to set up the connection). This database will NOT be publicly-accessible over the internet for security reasons.

_IF you're using VS Code as installed on your system_: your app will be accessible at http://localhost:3000, and your database at localhost, port **14330** (_YES, that's NOT A TYPO._ It <ins>**_is_**</ins> **14330**, in order to prevent any conflicts with any already-existing SQL Server instance on your local machine).



## support_files/*

`support_files/` contains a number of support files:
- `NPBookstore_Setup.sql`: SQL file used by `/NP_BED_Starter/seed_database.sh` to (re)create the `NPBookstore` database, and (re)seed it with initial seed data
- `s6-reset.sql`
- `s6-checkpoints.postman_collection.json`: Postman collection for testing your code
- `Bruno_collection/`: the equivalent of `s6-checkpoints.postman_collection.json`, but for [Bruno](https://www.usebruno.com)
