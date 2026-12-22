
FROM perl:5.40

WORKDIR /app

# Copy application files
COPY . .

# Install project dependencies
RUN cpanm --installdeps .

# Set production environment
ENV MOJO_MODE=production

# Expose application port
EXPOSE 10000

# Start NucleoVerse using Render's assigned port
CMD ["sh", "-c", "perl script/code_on daemon -l http://0.0.0.0:${PORT:-10000}"]