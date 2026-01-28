from invenio_assets.webpack import WebpackThemeBundle

theme = WebpackThemeBundle(
    __name__,
    ".",
    default="semantic-ui",
    themes={
        "semantic-ui": dict(
            entry={
                "projects_search": "./js/projects/search/index.js",
                "projects_deposit_form": "./js/projects/forms/index.js",
            },
            dependencies={},
            devDependencies={},
            aliases={
                "@js/projects": "./js/projects"
            },
        )
    },
)
