Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478478;
	b=HpGbRRg4HwmcJ5k8+vsH214LaSAdKB+7h0UEgJOy1tATvnW9pgIDagjueU43hAX5cGjX
	 ECDzqkbL2jyzXTaeJav8cSLl705pmLH8riAI2AZwndTMCp3NOYQsl79NgNjiBGzt/umSA
	 UzyStHsw5fLhum3gwS63qCD55vWFO25m1GtGhe8DVT5j/aaZPVz+z+asXFD3RrxV9Ove7
	 GHkAzFpjJh5E7e4KA/kwd8fNXEWiRARMQcPMcmxfIs3CrJurb/9wAhnVXgYgwSV22VxDZ
	 Yo/tMq1lqApoP4GOX67mh4kO3VTT0Nzku7PsgnRX7r+gBbQhkGgrUlOfaKPZ2qQGK6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=M7j1Gm2rp4TdsoAnBwfInA3YviTUwETXiNAvmzXSwMU=;
	b=tBoeu8jtj+e5P7e63i5OVGlqksbW3NihNKTVxXQxUamtjq6QJrAgyoXh3idt+wIXR1bB
	 9ffOKOsM2Y9i9zCauwQYNWZUrFLctIZr0H1pBdN+KjcqKON9NogmETduNrUjhwVbj5ExF
	 VfH/K1/Hyj0JmjyCZ3k1S9Qw8bCQkLYY0V+QtZrkxv0FfUvVS1ycuxqyNettC1Edjvrfl
	 N4+An0PnSzNkRqe8tprDHvsvjB55/Rw/YEBtDm40bNcCo1ioFGVicYAYkmsZq47j1ccGM
	 5p1OSsdkbAuntlZA2yuULe2qrmwbkPajPz87O3Bt/nnAlTfRQPvuYZQBEOZIYJDLpjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QksiQP/W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A8FEB606A332;
	Sat,  5 Dec 2026 13:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QksiQP/W
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C27271F00A13;
	Sat,  5 Dec 2026 13:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478478;
	bh=M7j1Gm2rp4TdsoAnBwfInA3YviTUwETXiNAvmzXSwMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QksiQP/Wr9Elwhdkk6IL5nrdGhCYlNilrkNQatw0G6L6o1SCnA2QW227v9C+lslnF
	 gvHaayGD3P+MzLpgimUiHeSz74W7HBTk4OEAFcQhDMT9QLpstFcnW5IZGvwRvjcmLj
	 +98SawQDMjkLhllSlRTeP1OwTojG2QnyIpt3CNg7tzHiGbdF4d96SO7rmjId8cY+Gr
	 0oJACNUBh0bzAVDSCX+GzTiut0SC8CbEBCsNFFzxriu9UJcSKlj3pnz279wphF9zaH
	 frFpZF1HY+rHdsLd5LGYRLYogpsox3x+24BYWz0pzJb0zTslE3LXByaykEUIawUEjD
	 imedTVa8d190w==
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
Subject: Re: [RFC PATCH v10 03/28] mount: Add mnt_ns_get_root()
Date: Sat,  5 Dec 2026 15:47:52 +0200
Message-ID: <20261205134752.1870035-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-4-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org> <20261205032633.1702772-4-jarkko@kernel.org>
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

diff --git a/fs/namespace.c b/fs/namespace.c
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -6949,6 +6949,18 @@ static void mntns_put(struct ns_common *ns)
 	put_mnt_ns(to_mnt_ns(ns));
 }
=20
+/**
+ * mnt_ns_get_root - Get the live root of a mount namespace
+ * @mnt_ns: Non-anonymous mount namespace with an active reference held
+ * @root: Storage for the referenced root path
+ *
+ * On success the caller must release @root with path_put(). If no filesys=
tem
+ * covers the initial root, clear @root and return -ENOENT. On lookup fail=
ure,
+ * leave @root unchanged.
+ *
+ * Context: Sleepable, without namespace_sem or mount_lock held.
+ * Return: 0 on success or a negative error code.
+ */
 int mnt_ns_get_root(struct mnt_namespace *mnt_ns, struct path *root)
 {
 	int err;
