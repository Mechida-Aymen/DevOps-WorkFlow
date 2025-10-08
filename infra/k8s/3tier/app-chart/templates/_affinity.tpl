{{- define "myapp.affinity" -}}
{{- if eq .Values.backend.scheduling.env "prod" }}
affinity:
  nodeAffinity:
    requiredDuringSchedulingIgnoredDuringExecution:
      nodeSelectorTerms:
        - matchExpressions:
            - key: role
              operator: In
              values:
                - backend
    preferredDuringSchedulingIgnoredDuringExecution:
      - weight: 100
        preference:
          matchExpressions:
            - key: env
              operator: In
              values:
                - prod
      - weight: 50
        preference:
          matchExpressions:
            - key: env
              operator: In
              values:
                - dev
{{- else if eq .Values.backend.scheduling.env "dev" }}
affinity:
  nodeAffinity:
    requiredDuringSchedulingIgnoredDuringExecution:
      nodeSelectorTerms:
        - matchExpressions:
            - key: role
              operator: In
              values:
                - backend
            - key: env
              operator: In
              values:
                - dev
{{- end }}
{{- end }}
