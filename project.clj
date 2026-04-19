(defproject cavalry-mcp "1.0.0-SNAPSHOT"
  :description "Clojure-first MCP server for Cavalry motion graphics with Ruby DSL"
  :url "https://github.com/example/cavalry-mcp"
  :license {:name "MIT"}
  :dependencies [[org.clojure/clojure "1.11.1"]
                 [org.clojure/core.async "1.6.681"]
                 [org.clojure/data.json "2.4.0"]
                 [com.fzakaria/slurp "0.1.5"]
                 [ring/ring-core "1.9.6"]
                 [ring/ring-json "0.5.1"]
                 [compojure "1.7.0"]
                 [org.xerial/sqlite-jdbc "3.44.1.0"]
                 [clojure.java.jdbc "0.7.12"]]
  :main cavalry.mcp.server
  :aot [cavalry.mcp.server]
  :target-path "target/%s"
  :profiles {:uberjar {:aot :all
                       :jvm-opts ["-Dclojure.compiler.direct-linking=true"]}}
  :resource-paths ["resources"])
