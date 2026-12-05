Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478518;
	b=jhJbv1D/vy8bECEhSxpQducjOKQk4ieTbMbgeB1q1yg+hCCZ4Ndkin73Qp2Xuy7e7sbl
	 K7bR5yl/C6GmaoyxbPds5CCekI0xfGSoGBXn6lemxgpCqAA7A1t0E24dOGxZnp7bv2fSD
	 efCbNMOHCuu7teqyfpwpXoYCWZoJJWvCILoHk4bjxjiau8JgE3EbG5eD/SvtU1bnePumK
	 AyEPaDB3DSExXQOvpzDn9jNjRBGCSlMjsPuZnGoXGrosgTfCH9jS6e+ZH97DdjTOva8xw
	 ePqpeA9SIJdHxNiPub8oaDjk/eG9RDjxVXcbaJrpDtaejc1GuAiWDFLx4rTCxfc0NaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2XyqquD9NNigkFF6akKaGJriJhm3d0keQlGwu5bkeYE=;
	b=BocEjoh6O7Ts4jc8Kht3XCZuAF4fSH9UYFpAyosBJz8J6O7zYxAjq1vaaKGK4shfBtGE
	 /CFzcNig3YAXep77GUg810bvnbVptXrAP5CPwcRQjYeK5RATP6mp3xCZB2r9DpA2cRocZ
	 FFmOMH9/lCZw5hbrM30HQWBLh/5Gj/OTKJ/w+QvcHCDTJTlf6MyAvY0sn4ldyGbFVjdxL
	 AT/UxqL7AQLVLEWY4wCvTICGDJNtAQpAzQ723xlM2i2AZTcn1iSY54wOR4qIu2uDEwmY1
	 8yCa49Ombcpc0viJYMah4wG7uijYACF1c7GpthW+/2WFnTJ87FPuh0YfU6t/N8VuDiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKMqTG+C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 472A1606A322;
	Sat,  5 Dec 2026 13:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKMqTG+C
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 34D7C1F0092B;
	Sat,  5 Dec 2026 13:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478517;
	bh=2XyqquD9NNigkFF6akKaGJriJhm3d0keQlGwu5bkeYE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PKMqTG+CSlPJDDybvG5/rvHG/1zXeq3oeQD/sOKOuOqcOy/Z8QHCbiZW9IMM2QxfL
	 g2+H3orcCXLNtg1q2iezfLm1fR85yvfJrd8YV78xNDiiwMvnuCF0VD+JlA3rPvGXSi
	 s7lBmU7jJx+oNraliqeCVA24T92sDy0n/cWJywl8W1LVMaW+SYfKHeWDbpIaiLpLM+
	 nfunLz94Cyk0xHcA9kzG6VIWvT/Q2if5ERENW7FCGDja6cYOD9ejwpyeUonXN25DC0
	 8QqLlBDcmJCSPkp2IQNdgxZoH0tTREkTRyGfmeyqr0yEVVqRyLJFqrJDyiU0QtRHoE
	 8rMV94D/KTQCQ==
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
Subject: Re: [RFC PATCH v10 04/28] mount: Enforce mount_too_revealing() for foreign mntns
Date: Sat,  5 Dec 2026 15:47:58 +0200
Message-ID: <20261205134759.1870065-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-5-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org> <20261205032633.1702772-5-jarkko@kernel.org>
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
@@ -6821,6 +6821,7 @@ static bool mnt_already_visible(struct mnt_namespace =
*ns,
 		return false;
=20
 	guard(namespace_shared)();
+	guard(mount_locked_reader)();
 	hlist_for_each_entry(mnt, &ns->mnt_visible_mounts, mnt_ns_visible) {
 		const struct super_block *sb_visible =3D mnt->mnt.mnt_sb;
 		struct mount *child;
@@ -6836,8 +6837,7 @@ static bool mnt_already_visible(struct mnt_namespace =
*ns,
 		if (sb_visible->s_iflags & SB_I_RESTRICTED_VARIANT)
 			continue;
=20
-		/* A local view of the mount flags */
-		mnt_flags =3D READ_ONCE(mnt->mnt.mnt_flags);
+		mnt_flags =3D mnt->mnt.mnt_flags;
=20
 		/* Don't miss readonly hidden in the superblock flags */
 		if (sb_rdonly(mnt->mnt.mnt_sb))
@@ -6865,7 +6865,7 @@ static bool mnt_already_visible(struct mnt_namespace =
*ns,
 		list_for_each_entry(child, &mnt->mnt_mounts, mnt_child) {
 			struct inode *inode =3D child->mnt_mountpoint->d_inode;
 			/* Only worry about locked mounts */
-			if (!foreign_ns && !(READ_ONCE(child->mnt.mnt_flags) & MNT_LOCKED))
+			if (!foreign_ns && !(child->mnt.mnt_flags & MNT_LOCKED))
 				continue;
 			/* Is the directory permanently empty? */
 			if (!is_empty_dir_inode(inode))
