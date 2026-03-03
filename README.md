
##  Introduction

Tuma MPESA Open Source POS is a web-based point of sale system forked from [opensourcepos/opensourcepos](https://github.com/opensourcepos/opensourcepos) to integrate the open source POS with mobile money (M-PESA and Airtel Money) as well as banks in Kenya.

The application is written in PHP, uses MySQL (or MariaDB) as the data storage back-end, and has a simple but intuitive user interface.

The latest `3.4` version is a complete overhaul of the original software. It uses CodeIgniter 4 as a framework and is based on Bootstrap 3 using Bootswatch themes. Along with improved functionality and security.

### Supported Payment Methods

This works with:
- **M-PESA Paybill number / Buy Goods Till Number**
- **Airtel Money**
- **Equity Bank**
- **Kenya Commercial Bank (KCB)**
- **Cooperative Bank of Kenya**
- **Diamond Trust Bank**
- **NCBA**
- **Loop**
- **Family Bank**
- **Stanbic Bank**
- **I&M Bank**
- **KWFT**
- **Faulu Bank**
- **Access Bank**
- **Standard Chartered Bank**
- **ABSA**
- **SBM Bank Kenya**
- **National Bank**
- **Sidian Bank**
- And more...

The features include:

- **M-PESA, Airtel Money, and bank payment integration** (supports 17+ Kenyan banks)
- Stock management (items and kits with an extensible list of attributes)
- VAT, GST, customer, and multi tiers taxation
- Sale register with transactions logging
- Quotation and invoicing
- Expenses logging
- Cash up function
- Printing and emailing of receipts, invoices and quotations
- Barcode generation and printing
- Database of customers and suppliers
- Multiuser with permission control
- Reporting on sales, orders, expenses, inventory status and more
- Receivings
- Gift cards
- Rewards
- Restaurant tables
- Messaging (SMS)
- Multilanguage
- Selectable Bootstrap based UI theme with Bootswatch
- MailChimp integration
- Optional Google reCAPTCHA to protect the login page from brute force attacks
- GDPR ready

##  Live Demo

We've got a live version of our latest master running for you to play around with and test everything out. 

You can [check out the demo here](https://pos.tuma.co.ke) and log in with these credentials.  
 Username `guest`  
 Password `12345678`



##  Installation

### Requirements

- **PHP version `8.1+`** is required. Please note that PHP needs to have the extensions `php-json`, `php-gd`, `php-bcmath`, `php-intl`, `php-openssl`, `php-mbstring`, `php-curl` and `php-xml` installed and enabled.
- **MySQL `5.7`** or **MariaDB `10.x`** (MariaDB might offer better performance)
- **Apache `2.4`** (Nginx should work fine too)

### Quick Start Installation

1. **Import the Database**
   - Import the SQL file: `tuma_mpesa_pos.sql` into your MySQL/MariaDB database

2. **Configure Database Credentials**
   - Copy `.env.example` to `.env`
   - Edit `.env` and set your database credentials:
     ```
     database.default.hostname = localhost
     database.default.database = your_database_name
     database.default.username = your_username
     database.default.password = your_password
     ```

3. **Access the Application**
   - Point your browser to: `https://{yourhost}/public`
   - Login with default credentials:
     - **Username:** `admin`
     - **Password:** `12345678`

4. **Sign Up for Tuma Merchant Account**
   - Register at [merchant.tuma.co.ke](https://merchant.tuma.co.ke)
   - Follow the onboarding guide: [Tuma Bank API Documentation](https://tuma.co.ke/updated-sbm-bank-kenya-api-documentation-and-guide-tutorial/)
   - The onboarding process is the same for all supported banks
   - Generate your API keys after completing onboarding

5. **Configure Tuma API Keys**
   - In the POS system, navigate to: **Office > Configuration > Tuma**
   - Enter your API keys generated from the merchant portal
   
   ![Tuma Configuration](screenshots/tuma_config.png)

### Testing a Sale with M-PESA

1. Go to **Sales** in the navigation menu
2. In the "Find item" search bar, type `test` and click on the **test item**
3. On the right side, under payment type, select **M-PESA**
   
   ![Select M-PESA Payment Option](screenshots/select_mpesa_option.png)

4. A modal will appear - enter the M-PESA phone number
   
   ![Enter M-PESA Number](screenshots/enter_mpesa_number.png)

5. Payment is initiated. A modal appears waiting for the customer to authorize the prompt on their phone
   
   ![Waiting for M-PESA Prompt](screenshots/waiting_for_mpesa_prompt.png)

6. Once the customer completes the payment, a success message is displayed
   
   ![Success Message](screenshots/success_mpesa.png)

### Alternative Installation Methods

#### Local Install (Detailed)

1. Download the latest release or clone this repository
2. Create/locate a new MySQL database to install the POS into
3. Execute the file `tuma_mpesa_pos.sql` to create the tables and initial data
4. Unzip and upload files to your web server
5. Open `.env` file and modify credentials to connect to your database
6. Go to your install `public` directory via the browser
7. Log in using the credentials above
8. If everything works, set the `CI_ENVIRONMENT` variable to `production` in the `.env` file

#### Local Install Using Docker

OSPOS can be deployed using Docker on Linux, Mac, and Windows. This setup dramatically reduces the number of possible issues as all setup is now done in a Dockerfile.

**Note: This setup is not suited for production usage! Change the default passwords in the compose file before exposing the containers publicly.**

Start the containers using:
```bash
docker-compose up
```

#### Nginx Install Using Docker

Since version `3.3.0`, the Docker installation offers a reverse proxy based on Nginx with Let's Encrypt TLS certificate termination (HTTPS connection).

Before starting:
1. Edit the `docker/.env` file and configure MySQL/MariaDB and phpMyAdmin passwords
2. Register with Let's Encrypt and configure your host domain name and email in `docker/.env`
3. Set `STAGING` to `0` when your configuration is correct

Run the installation:
```bash
docker/install-nginx.sh
```

To uninstall (WARNING: This will wipe all data):
```bash
docker/uninstall.sh
```

#### Cloud Install

If you choose DigitalOcean, [through this link](https://m.do.co/c/ac38c262507b), you will get a [**free $100, 60-day credit**](https://m.do.co/c/ac38c262507b).

### Support

For inquiries or support, contact:
- **Email:** support@tuma.co.ke
- **Phone:** +254 782 411 538

For more information and recommendations on support hardware, like receipt printers and barcode scanners, read [this page](https://github.com/opensourcepos/opensourcepos/wiki/Supported-hardware-datasheet) on this wiki.

##  Contributing

Everyone is more than welcome to help us improve this project. If you think you've got something to help us go forward, feel free to open a [pull request]() or join the conversation on [Element](https://app.gitter.im/#/room/#opensourcepos_Lobby:gitter.im).

Want to help translate Open Source Point of Sale in your language? You can find [our Weblate here](https://translate.opensourcepos.org), sign up, and start translating. You can subscribe to different languages to receive a notification once a new string is added or needs updating. Have a look at our [guidelines](https://github.com/opensourcepos/opensourcepos/wiki/Adding-translations) below to help you get started.

Only with the help of the community, we can keep language translations up to date. Thanks!

##  Reporting Bugs

Before creating a new issue, you'll need copy and include the info under the `System Info` tab in the configuration section in most cases. If that information is not provided in full, your issue might be tagged as pending.

If you're reporting a potential security issue, please refer to our security policy found in the [SECURITY.md](SECURITY.md) file.

NOTE: If you're running non-release code, please make sure you always run the latest database upgrade script and download the latest master code.

##  FAQ

- If you get the message `system folder missing`, then you have cloned the source using git and you need to run a build first. Check [INSTALL.md](INSTALL.md) for instructions or download latest zip file from [GitHub releases](https://github.com/opensourcepos/opensourcepos/releases) instead.

- If at login time you read `The installation is not correct, check your php.ini file.`, please check the error_log in `public` folder to understand what's wrong and make sure you read the [INSTALL.md](INSTALL.md). To know how to enable `error_log`, please read the comment in [issue #1770](https://github.com/opensourcepos/opensourcepos/issues/1770#issuecomment-355177943).

- If you installed your OSPOS under a web server subdir, please edit `public/.htaccess` and go to the lines with the comments `if in web root` or `if in subdir`, uncomment one and replace `<OSPOS path>` with your path, and follow the instruction on the second comment line. If you face more issues, please read [issue #920](https://github.com/opensourcepos/opensourcepos/issues/920) for more information.

- Apache server configurations are SysAdmin issues and not strictly related to OSPOS. Please make sure you can show a "Hello world" HTML page before pointing to OSPOS public directory. Make sure `.htaccess` is correctly configured.

- If the avatar pictures are not shown in items or at item save you get an error, please make sure your `writable` and subdirs are assigned to the correct owner and the access permission is set to `750`.

- If you install OSPOS in Docker behind a proxy that performs `ssloffloading`, you can enable the URL generated to be HTTPS instead of HTTP, by activating the environment variable `FORCE_HTTPS = 1`.

- If you install OSPOS behind a proxy and OSPOS constantly drops your session, consider whitelisting the proxy IP address by setting `public array $proxyIPs = [];` in the [main PHP config file](https://github.com/opensourcepos/opensourcepos/blob/master/app/Config/App.php).

- If you have suhosin installed and face an issue with CSRF, please make sure you read [issue #1492](https://github.com/opensourcepos/opensourcepos/issues/1492).

- PHP `≥ 8.1` is required to run this app.


##  License

Open Source Point of Sale is licensed under MIT terms with an important addition:

The footer signature "© 2010 - _current year_ · opensourcepos.org · 3.x.x - _hash_" including the version, hash and link to our website MUST BE RETAINED, MUST BE VISIBLE IN EVERY PAGE and CANNOT BE MODIFIED.

Also worth noting:

_The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software._

For more details please read the [LICENSE](LICENSE) file.

It's important to understand that although you are free to use the application, the copyright has to stay and the license agreement applies in all cases. Therefore, any actions like:

- Removing LICENSE and/or any license files is prohibited
- Authoring the footer notice replacing it with your own or even worse claiming the copyright is absolutely prohibited
- Claiming full ownership of the code is prohibited

In short, you are free to use the application, but you cannot claim any property on it.

Any person or company found breaching the license agreement might find a bunch of monkeys at the door ready to destroy their servers.

##  Credits

| <div align="center">DigitalOcean</div> | <div align="center">JetBrains</div> | <div align="center">Travis CI</div> |
| --- | --- | --- |
| <div align="center"><a href="https://www.digitalocean.com?utm_medium=opensource&utm_source=opensourcepos" target="_blank"><img src="https://github.com/user-attachments/assets/fbbf7433-ed35-407d-8946-fd03d236d350" alt="DigitalOcean Logo" height="50"></a></div> | <div align="center"><a href="https://www.jetbrains.com/idea/" target="_blank"><img src="https://github.com/opensourcepos/opensourcepos/assets/12870258/187f9bbe-4484-475c-9b58-5e5d5f931f09" alt="IntelliJ IDEA Logo" height="50"></a></div> | <div align="center"><a href="https://www.travis-ci.com/" target="_blank"><img src="https://github.com/opensourcepos/opensourcepos/assets/12870258/71cc2b44-83af-4510-a543-6358285f43c6" alt="Travis CI Logo" height="50"></a></div> |
| Many thanks to [DigitalOcean](https://www.digitalocean.com) for providing the project with hosting credits. | Many thanks to [JetBrains](https://www.jetbrains.com/) for providing a free license of [IntelliJ IDEA](https://www.jetbrains.com/idea/) to kindly support the development of OSPOS. | Many thanks to [Travis CI](https://www.travis-ci.com/) for providing a free continuous integration service for open source projects. |
