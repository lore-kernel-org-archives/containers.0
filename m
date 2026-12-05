Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478532;
	b=IR8MJV96gCJdGtmZ3fhCg+YPuWv1xAm4ZGQI5yHCOCxmy3c7X3VNAM3X39CYAETxXRkb
	 7BzYPIDmqHz/guofG+R+j8FwPyg9JofNsFacGULh9zoZCZAv1R9v/BlN+5VSDKHUY7Cma
	 jiwaT09lMrb9FKqLPKn1LDOlUQu3JC86W/apxPelLKJELhrrXR9MP7qmFj9ZIRXsUjT9b
	 oFVV6aMwCFZuZNU3LzQ5KgejNTnH/HgliDR9l7/wkeyEPbReG93DEEIUuzkbQwSCeNLYZ
	 KRfSsvujJVG4Xl44B1fmHtmHbM9pyR2yUFxkna5nm3PAC//iMMKwoC9YbPjr8jqhbbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZgNV0m7MdqX5sa5vhlgRbSgBLUOk7Noowp//Hh2f/EU=;
	b=1LBmJqZDCwVSrp/okxXyXR7TprQgEMcBHL6sDeFeJ6QTdGFiX1MlCpeKrDzSn3yqbmmd
	 TQw5yrNT8P0m5QaIWQqA7SMt/G74ldpEQPVybhTpD1e/0ygSG8VkslE8R0JRSlqMFfUQM
	 4k2CNMXgFgwzf0+9OzH5oo5IsdP1pi9P5k+GH7ZCKj3ftzIaKW9txlgs/i9hp3eXmW3wN
	 +672s86f8FqgdGwzZ9rwdlt+yWEzEw5MgUmiJouSaJB1hSxqHQjGaIlJybvocR9qX8cqi
	 AgVQPKgLJBBgljW+IRW2g8laCjidUJDj3yVXMQKNEed3keiAF+wQTxAOacy+Tf7VDJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAB6NaN9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CA57D606A322;
	Sat,  5 Dec 2026 13:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAB6NaN9
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F26011F00A10;
	Sat,  5 Dec 2026 13:48:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478532;
	bh=ZgNV0m7MdqX5sa5vhlgRbSgBLUOk7Noowp//Hh2f/EU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lAB6NaN9vxAXOQYk/xVrwoJG1ilYp9wCQLTDL8lV1zoGKZCOS/41TeO8moN/7PnYV
	 T1bhpQJEgFvX3JjsLZD41SGd6FfVrbXH+tSffEZ6tStD9mv1NUpy4f7nKumQsljsrN
	 NJmlFnfUKxIMn1RRfx71Q0ftOru+eLsGPV3QuJDH1rWXT8dnWfUJd7/3z06EOksObh
	 xUTtxaREOU0+mLpYue+T0Xg3nRIVhXjLhKqii52J3BhUGlZlTscFXimQ8IsRT++grx
	 e9hpz5fWQIwg+kCLDFLLtufKEaMX2Bf6zIvVnc8A4VUD4JUGsB6pfuOwPiLyX2Rl3Y
	 F/MmSyiqNsvRw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	aleksa@amutable.com,
	alex@amutable.com,
	viro@zeniv.linux.org.uk,
	ast@kernel.org,
	akpm@linux-foundation.org,
	andrii@kernel.org,
	luto@amacapital.net,
	arnd@arndb.de,
	baolin.wang@linux.alibaba.com,
	bsegall@google.com,
	brauner@kernel.org,
	daniel@iogearbox.net,
	david@kernel.org,
	dhowells@redhat.com,
	dwmw2@infradead.org,
	dave@stgolabs.net,
	dietmar.eggemann@arm.com,
	eddyz87@gmail.com,
	emil@etsalapatis.com,
	ebiggers@kernel.org,
	georgia.garcia@canonical.com,
	giuseppe@scrivano.org,
	gnoack@google.com,
	hughd@google.com,
	ihor.solodrai@linux.dev,
	mingo@redhat.com,
	jmorris@namei.org,
	jack@suse.cz,
	jgg@nvidia.com,
	jlayton@kernel.org,
	jolsa@kernel.org,
	john.johansen@canonical.com,
	corbet@lwn.net,
	josef@toxicpanda.com,
	juri.lelli@redhat.com,
	kees@kernel.org,
	kprateek.nayak@amd.com,
	kpsingh@kernel.org,
	memxor@gmail.com,
	lennart@poettering.net,
	liam@infradead.org,
	manfred@colorfullife.com,
	martin.lau@linux.dev,
	matt@bobrowski.net,
	mgorman@suse.de,
	mhocko@suse.com,
	mic@digikod.net,
	rppt@kernel.org,
	neal@gompa.dev,
	oleg@redhat.com,
	paul@paul-moore.com,
	ptikhomirov@virtuozzo.com,
	peterz@infradead.org,
	rdunlap@infradead.org,
	serge@hallyn.com,
	sergeh@kernel.org,
	skhan@linuxfoundation.org,
	song@kernel.org,
	stephen.smalley.work@gmail.com,
	rostedt@goodmis.org,
	vschneid@redhat.com,
	vincent.guittot@linaro.org,
	yonghong.song@linux.dev,
	zygmunt.krynicki@canonical.com
Subject: Re: [RFC PATCH v10 16/28] exit: Support P_RUNFD in waitid()
Date: Sat,  5 Dec 2026 15:48:48 +0200
Message-ID: <20261205134848.1870134-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-17-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org> <20261205032633.1702772-17-jarkko@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

diff --git a/kernel/runfd.c b/kernel/runfd.c
index 843f7f52fa95..56149dd3b4be 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -69,6 +69,8 @@ void runfd_put(struct run *c)
 	runfd_free(c);
 }
=20
+DEFINE_FREE(runfd_put, struct run *, runfd_put(_T))
+
 static __poll_t runfd_poll(struct file *file, poll_table *wait)
 {
 	struct run *run =3D file->private_data;
@@ -241,17 +243,21 @@ static long runfd_share_nsfd(struct run *c, unsigned =
long arg)
  *
  * ``waitid(P_RUNFD, run_fd, infop, options, NULL)`` waits freezably until
  * ``run_fd`` reaches ``RUNFD_DEAD`` (unless ``WNOHANG`` or ``O_NONBLOCK``=
 is
- * set) and writes init's exit information into ``infop`` without consumin=
g it.
+ * set) and writes init's exit information into ``infop``. The information
+ * remains available to other waiters. Init's parent reaps the process
+ * separately once it becomes waitable.
+ *
  * ``options`` must include ``WEXITED`` and may include ``WNOHANG`` and
- * ``WNOWAIT``; ``rusage`` must be ``NULL``, and the caller must run in an
- * ancestor active PID namespace.
+ * ``WNOWAIT``. ``WNOWAIT`` leaves the behavior unchanged. ``rusage`` must=
 be
+ * ``NULL``, and the caller must run in an ancestor active PID namespace.
+ * ``IORING_OP_WAITID`` does not support ``P_RUNFD``.
  */
 long runfd_waitid(int upid, struct waitid_info *infop, int options,
 		  struct rusage *ru)
 {
 	struct pid_namespace *pid_ns;
 	unsigned int f_flags;
-	struct run *run;
+	struct run *run __free(runfd_put) =3D NULL;
 	bool nonblock;
 	int status;
 	kuid_t uid;
@@ -264,13 +270,19 @@ long runfd_waitid(int upid, struct waitid_info *infop=
, int options,
 	if (!(options & WEXITED))
 		return -EINVAL;
=20
-	CLASS(fd, f)(upid);
-	if (fd_empty(f) || !runfd_is_file(fd_file(f)))
-		return -EBADF;
+	{
+		CLASS(fd, f)(upid);
+
+		if (fd_empty(f) || !runfd_is_file(fd_file(f)))
+			return -EBADF;
+
+		f_flags =3D READ_ONCE(fd_file(f)->f_flags);
+		run =3D fd_file(f)->private_data;
+		refcount_inc(&run->usage);
+		/* Don't pin the file across the wait: release may kill init. */
+	}
=20
-	f_flags =3D READ_ONCE(fd_file(f)->f_flags);
 	nonblock =3D (options & WNOHANG) || (f_flags & O_NONBLOCK);
-	run =3D fd_file(f)->private_data;
 	pid_ns =3D task_active_pid_ns(current);
=20
 	if (!pidns_is_ancestor(run->ns->pid_ns_for_children, pid_ns))
