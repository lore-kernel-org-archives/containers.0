Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618508;
	b=j1/3xpLn5KdE9SXS/HTks0C6KrexkUrHepVfFKL5FkTdFlllftWMmXOb/ZW26qgHKhGK
	 PFu/uevHq81f67dlWErIAAsAM9pWHxDkDSpilkvS86kyJZIwrgAmQPLLEltkcOSr9ySVp
	 xyDv4mbB6iV37Hv1nIiOD4+1EDnUzJFCyuS6scXb/tx33oRt5WF4gHe+XhdjPq2sKcdsY
	 a7c2RYQ2m/6alAWR2vYZZHd9nFd1TR+MuqtxP1ScnKiZu09HXkfEmJhamFT2CqUZmUtdW
	 1fs0hW9fYFyb6foMvPenJOfObd2OQlWdeqTUZVL5S6CHG+EA7aywJvfGQPMVEc9Bvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EaMmUHzr+PwXJYLLI/IVE4sbwD1hJyUu87Lm5M899fQ=;
	b=H83cUDhrvmijI12KvRRoUoZ4u+yUm5ZmFgvIAE1jqG3RP4oRxpzfWT8DnH2DqGHUr9xN
	 NwP6hsSltyWCyMwdkaW3DN29+sGKDZ5H0Bqh44mfAVZSnqq4jHtIQNc09QQqpVXnGG3Sr
	 6bVv5ZNL74IODihLdDG0tetiqo0cmZixEgm0mIunlBiamIczjHlt5D9AMW4UHfkOE8a6Q
	 yHY2yP/F8ZbyPyFSCD4HGWd3WROUFecVCaqW08luawN0C9jOUX68BdmuMpnwsD/TUZV4Z
	 7gUI1LXu2xowTGOgxBgT4S2qWt+3J4RcOo8/KiLFY3MQK/m9lKRmPTegEHuCBT4D36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ld8ktPwr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6E9CF60A5BE5;
	Mon,  7 Dec 2026 04:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ld8ktPwr
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4800D1F00A1B;
	Mon,  7 Dec 2026 04:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618508;
	bh=EaMmUHzr+PwXJYLLI/IVE4sbwD1hJyUu87Lm5M899fQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ld8ktPwrXKKfqRsLPaD08mU6sTkXS3I7M443f/o4tL7o5QxWLeOuUYQfwQE3zBNAv
	 BFkcnhf8G0g8Ropr1q8NGOhm1ySPYBR18oAErKSgIDWO+C0wyHWd9ZdyPwxAWKfR+H
	 gSibBkHsqABMdrF9i6VSrPNuz6qiCOeQ96vfG/Swu1ohK3cxn0IWDjJca+IpdayMrx
	 12P9mML5SScyXlMf0oWhoL/Slw9W0b6vzFHEEs54Pt0Dx3dDZrL/dXtTR9zfJobgSX
	 8JIHhwMu9avYVI+A3xDnBdLlth4P1XSyrGPc1eM0g8yQEMpDPXIgsUYvCrbwtIp/Hf
	 wsFhqmxrtGHcQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v11 13/29] security: Call namespace_free hook without a security blob
Date: Mon,  7 Dec 2026 06:40:26 +0200
Message-ID: <20261207044042.3902629-14-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

security_namespace_free() returns early when ns->ns_security is NULL,
skipping the namespace_free hook whenever no LSM allocates a namespace
blob. Policies that keep namespace state outside the blob, such as BPF
LSM programs using maps, are then not told when a namespace goes away.

Call the hook unconditionally. kfree() already accepts NULL.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/security.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/security/security.c b/security/security.c
index edef3bb3b939..b7d57ca7197e 100644
--- a/security/security.c
+++ b/security/security.c
@@ -3422,11 +3422,7 @@ int security_namespace_init(struct ns_common *ns)
  */
 void security_namespace_free(struct ns_common *ns)
 {
-	if (!ns->ns_security)
-		return;
-
 	call_void_hook(namespace_free, ns);
-
 	kfree(ns->ns_security);
 	ns->ns_security = NULL;
 }
-- 
2.47.3

