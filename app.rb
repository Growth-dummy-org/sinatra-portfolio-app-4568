# Ruby Sinatra portfolio app (build variant 1)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-portfolio-123"

ITEMS = []

get "/portfolios" do
  ITEMS.join("\n")
end

post "/portfolios" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
