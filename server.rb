require 'webrick'
require 'webrick/https'

server = WEBrick::HTTPServer.new(
  Port: ENV['port'] || 8443,
  BindAddress: '0.0.0.0',
  DocumentRoot: '.',
  SSLEnable: true,
  SSLCertificate: OpenSSL::X509::Certificate.new(File.read('cert.pem')),
  SSLPrivateKey: OpenSSL::PKey::RSA.new(File.read('key.pem'))
)

trap('INT') { server.stop }
server.start
