require 'debug'
require "awesome_print"

class App < Sinatra::Base
    register Sinatra::Reloader

    def db
      return @db if @db

      @db = SQLite3::Database.new(DB_PATH)
      @db.results_as_hash = true

      return @db
    end

    get '/' do 
        redirect('/todos')
    end

    get '/todos' do  
        @todos = db.execute ('SELECT * FROM todos ORDER BY completed') 
        ap @todos     
        erb(:'todos/index')
    end

    get  '/todos/new' do
        erb(:'todos/new')
    end

    post '/todos' do 
        name = params['name']
        description = params['description']

        db.execute('INSERT INTO todos (name, description) VALUES (?, ?)', [name, description])

        redirect('/todos')
    end

    get '/todos/:id' do
      @todo = db.execute('SELECT * FROM todos WHERE id = ?', [params['id']]).first
      erb(:'todos/show')
    end

        post '/todos/:id/delete' do
      db.execute('DELETE FROM todos WHERE id = ?', [params['id']])
      redirect('/todos')
    end
end
