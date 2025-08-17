FROM mongo:7.0.23

# Expose default MongoDB port
EXPOSE 27017

ARG ROOT_USERNAME=admin
ARG ROOT_PASSWORD=admin
ARG TRANSPORTHUB_USERNAME=transporthub
ARG TRANSPORTHUB_PASSWORD=transporthub

# Optional: Set environment variables (uncomment and set values if needed)
ENV MONGO_INITDB_ROOT_USERNAME=${ROOT_USERNAME:-admin}
ENV MONGO_INITDB_ROOT_PASSWORD=${ROOT_PASSWORD:-admin}
ENV MONGO_INITDB_TRANSPORTHUB_USERNAME=${TRANSPORTHUB_USERNAME:-transporthub}
ENV MONGO_INITDB_TRANSPORTHUB_PASSWORD=${TRANSPORTHUB_PASSWORD:-transporthub}
# Declare a volume for MongoDB data
# This allows data to persist even if the container is removed
# and makes it easier to manage data outside the container.
# The default MongoDB data directory is /data/db
# which is where MongoDB stores its data files.
VOLUME /data/db

# Copy initialization scripts
COPY ./init-mongo.js /docker-entrypoint-initdb.d/

CMD ["mongod"]