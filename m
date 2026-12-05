Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478537;
	b=tkCMc5B0T9KvCfRDihgf23nnKUX8M9dP+Lsf+amtfTu4E2kGZNvfnpMgayA9Oe+XRFaK
	 TvqfDnzJgp32qyIKnLar2BnX9zJhTrxLyPjk5R6Y2gPTmTFTR3PU2ktCP2C8NlhcU8bwc
	 Xgq3xoYXhrv0xyNEFah0LpdgLI0UvCZaghZ9CTbqQpl99z6GnBtwflHhbLKfL00CwiBLc
	 K4fQh666EFDnUMQoDW6gZaAOiCH6IZlPJorbk0r5H/dnVwYRXGNa90Pw25l8mNyAnPSBJ
	 xZF+0wvL4Pq9vPN+GCU0kl35IrXYXEmGDV3JQSSDduGp6IJsz5nArkItIo0j/MemI3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478537;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6NEuYGm+P8pjizTpWjhV6+f7Ba6n+VRdDu2jFPl87to=;
	b=4OUFkAs67zFSTOl3n3LsCuP+99FwLjT3ZPZOOFmJNXgoTB9ud1WbJklw0lLWjnzkxYtu
	 GvTRVRj/IfJEMy1MGgf1KaytDl5/6BuWulotOAnc40srsnHm511VP3jQVXK2qkh4apFPa
	 o3xJd8vOK+b5EuPKUr7qKf/0OxP59NsX6ln66t1NtvpcIes70Fv7AkV/EPkYgTSAivSlN
	 IS/xumV8X1FcPODNO+u5DnjMCfppepHv79v46TxkHRFmODoqXoUcP836yxb2Lc78vbtMY
	 BLfPTh90tDmq4RXiPCO5DNkDdf7W7f0/6c+zTU7qKfW7wRH5gNhVWtKLZWXgTwAWrnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEdNMeIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 63989606A334;
	Sat,  5 Dec 2026 13:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEdNMeIt
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7CBCE1F00A07;
	Sat,  5 Dec 2026 13:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478537;
	bh=6NEuYGm+P8pjizTpWjhV6+f7Ba6n+VRdDu2jFPl87to=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hEdNMeItEsmmiB8f1hLTV/h1PYh+tBf8Kgjzt2NCqGomFyfytzOcze5qmlk/uynEs
	 7HKyUSEi+mJM+3AOEy1FIOSJAKG+Q20lM0Lp+B00ASgs5UwUMzIXWfRKe3y9Q7+Sqa
	 BfZoTwq9xEesqQclK29KfalxRqaEvlTtl+CCE/kja90fzL0o/JUDAUOgs9xZfOYeTA
	 /K9gZ0ccg84P6rP8l7zqZPAs1J9I8nIgaYvUS7fvyu4loHwEHmCazQ0U1aiHik/9Zh
	 ZIPKyQlDFp9YL7pBdtfDCRjk2QH6uNJatlInd0xs1DGgSgQkvn8SllN6gSAj5sjtxh
	 oWeef3HLwuH6A==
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
Subject: Re: [RFC PATCH v10 20/28] proc: Implement ->set_run() fs_context operation
Date: Sat,  5 Dec 2026 15:48:53 +0200
Message-ID: <20261205134853.1870162-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-21-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org> <20261205032633.1702772-21-jarkko@kernel.org>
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

diff --git a/fs/proc/root.c b/fs/proc/root.c
index de14a7933ee5..8e64572937db 100644
--- a/fs/proc/root.c
+++ b/fs/proc/root.c
@@ -180,8 +180,6 @@ static int proc_parse_param(struct fs_context *fc, stru=
ct fs_parameter *param)
=20
 	switch (opt) {
 	case Opt_gid:
-		if (!kgid_has_mapping(fc->user_ns, result.gid))
-			return invalfc(fc, "Invalid gid");
 		ctx->gid =3D result.gid;
 		break;
=20
@@ -241,11 +239,8 @@ static int proc_apply_options(struct proc_fs_info *fs_=
info,
 	    ctx->pidonly !=3D fs_info->pidonly)
 		return invalf(fc, "proc: subset=3Dpid cannot be changed\n");
=20
-	if (ctx->mask & (1 << Opt_gid)) {
-		if (!kgid_has_mapping(fc->user_ns, ctx->gid))
-			return invalfc(fc, "Invalid gid");
+	if (ctx->mask & (1 << Opt_gid))
 		fs_info->pid_gid =3D ctx->gid;
-	}
 	if (ctx->mask & (1 << Opt_hidepid))
 		fs_info->hide_pid =3D ctx->hidepid;
 	if (ctx->mask & (1 << Opt_subset))
