#
# Copiar ficheros de configuración de apache2 que incluyen:
#
# - apache2.conf,
# - apolo.olimpo.test.conf
# - atenea.olimpo.test.conf
#

# tu código aquí

#
# Habilitar los servidores virtuales
#

# tu código aquí

#
# Reiniciar el servicio
#

# tu código aquí

cp -v /vagrant/files/mercurio.olimpo.test/apolo.olimpo.test.conf /etc/apache2/sites-available/
cp -v /vagrant/files/mercurio.olimpo.test/atenea.olimpo.test.conf /etc/apache2/sites-available/


a2ensite apolo.olimpo.test.conf
a2ensite atenea.olimpo.test.conf

a2dissite 000-default.conf

systemctl restart apache2
systemctl status apache2