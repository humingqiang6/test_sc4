-module(sup_tree_0bjpouk0li6p).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ChildSpecs = [
        % Example worker process
        #{
            id => my_worker,
            start => {my_worker, start_link, ["worker_name"]},
            restart => permanent,
            shutdown => 5000,
            type => worker,
            modules => [my_worker]
        }
    ],
    
    % Supervisor strategy
    SupFlags = #{
        strategy => one_for_one,
        intensity => 10,
        period => 10
    },
    
    {ok, {SupFlags, ChildSpecs}}.