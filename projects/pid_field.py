class ProjectPIDField:
    def __init__(*args, **kwargs):
        pass

    def resolve(self, id_):
        from projects import projects_model

        # try to resolve as record first
        try:
            return projects_model.Record.pid.resolve(id_)
        except Exception:
            pass

        # then try to resolve as draft
        return projects_model.Draft.pid.resolve(id_, registered_only=False)
