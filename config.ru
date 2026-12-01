# Static file server for Render Web Service (Ruby/Puma) deploys.
# Recommended deploy is a Static Site (see render.yaml), which does not use this.
# Start Command for the Web Service route: bundle exec puma

root = File.expand_path(__dir__)

app = lambda do |env|
  path = env["PATH_INFO"].to_s
  path = "/index.html" if path == "/" || path.empty?
  file = File.join(root, path)

  if File.file?(file) && File.expand_path(file).start_with?(root)
    type = Rack::Mime.mime_type(File.extname(file), "application/octet-stream")
    body = File.binread(file)
    [200, { "content-type" => type, "content-length" => body.bytesize.to_s }, [body]]
  else
    body = File.binread(File.join(root, "index.html"))
    [200, { "content-type" => "text/html", "content-length" => body.bytesize.to_s }, [body]]
  end
end

run app
