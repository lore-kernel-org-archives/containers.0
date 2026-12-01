Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094736;
	b=WYwN8tO1NHt/DAqA1SICQv8RXbQOZ6qhmc6IoJhS7dI2LuX0TAIS9sZV8smTsWMCgL7C
	 xY1Dg0MI4dGzIzKg8N/aY0WqMiYIh2u5AiK7X6mHTwbAoLpUnT7aPq1/UQYrGyzqTNKwI
	 FNfQa71tz2ht6huY6igwOAurierfI+5qyIBlqD+9+pMXGXCDzp+eCKhit7xQQXM8YwhKM
	 g7QB7oeG/BqI0KlebJCE9e1M4KeRLqrFj/e7RTyKtnKBmjs9HE4FsZRfoq5N8Y3Zqt3YF
	 n2YrFlwMaxXiOITn0ywKFwxiV/BBBwnr9v/BKiA8iNryaI6zTIi4S505cmX8sjU/IwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094736;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YQ/PReeHMeYqyXkCSPTmMJeEW6VmwZ3K9bLm0uzN+dM=;
	b=DjVrMql5/2xyQGQDliWXcZOAeRy9icV3s10GmGLWLAZEKoF1Q/aRlKlyv22V5ayEjYKZ
	 UbUX2YvEUaGN3qfIQ4U1VW+h7bT3sFxD6h96gpQMtbFRSMTrCiJD8U43AahqNKgOuhiP8
	 8BHDc0FMzJFG8Q9KvOT3OnyTr1xPsa0J0ktO1CUu+aDO0loxrqqXFwrB9Ib+TFX0G/lLd
	 xMZDg2cAujmDZqE9DjKD/OEV9mmebTsIzObo2N3gOHDWGOyOp/SpCOeXBe2S7qv2qZYhM
	 yLw0FNKGSuiS8Xg4665knK/59PXAXTokD0Mor8M2qsmYRqB13lcloBacIQ3vA/HfOJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfGPjQIM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 45641606A680;
	Tue,  1 Dec 2026 03:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfGPjQIM
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 337701F0089C;
	Tue,  1 Dec 2026 03:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094735;
	bh=YQ/PReeHMeYqyXkCSPTmMJeEW6VmwZ3K9bLm0uzN+dM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VfGPjQIMHQiGVI6keCkRajfIKtmz8VGrOWPDq5wqQgRuEfZ02xAawMaWOoQDHM+De
	 hFGiLXWdcniJBnc21V8mnlnH/Kt/Fxmq4ne/Nlxzc54feqgAxSC4MOnbvVsutFZz1Y
	 XfEFnsxht63xVPsL7OqvBvMPiKR6TQEKn/YUgN8GfnApxM7M+CEcfdqBZFvP3ldMWy
	 eFTjzW3XBy3h5uQcG0+m5FRs9CFf04qz7rmAk2Zty9cLovbnGKKCvXLs5mXfnIix5F
	 SuqJSDHfJDfYT62qIMENG0w87ZxWJpBIrzNanCQAkWnahNZEJzNyiRPjKEVUBeaSzm
	 YsCdRMjiKqsng==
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
Subject: [RFC PATCH v9 25/29] bpf: Register nsexec LSM hooks
Date: Tue,  1 Dec 2026 05:09:57 +0200
Message-ID: <20261201031002.593830-26-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201031002.593830-1-jarkko@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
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

BPF LSM programs need sleepable and untrusted hook classifications for
the nsexec LSM hooks in order to attach policies to nsexec
allocation, namespace sharing, cloning, signaling, and release.

Register bpf_lsm_nsexec_alloc, bpf_lsm_nsexec_share,
bpf_lsm_nsexec_clone, and bpf_lsm_nsexec_kill in
sleepable_lsm_hooks, and bpf_lsm_nsexec_alloc and
bpf_lsm_nsexec_free in untrusted_lsm_hooks under CONFIG_NSEXEC.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 kernel/bpf/bpf_lsm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..41a62fb08656 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -16,6 +16,7 @@
 #include <linux/btf_ids.h>
 #include <linux/ima.h>
 #include <linux/bpf-cgroup.h>
+#include <linux/nsexec.h>
 
 /* For every LSM hook that allows attachment of BPF programs, declare a nop
  * function where a BPF program can be attached. Notably, we qualify each with
@@ -404,6 +405,12 @@ BTF_ID(func, bpf_lsm_task_setscheduler)
 BTF_ID(func, bpf_lsm_userns_create)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_setintegrity)
+#ifdef CONFIG_NSEXEC
+BTF_ID(func, bpf_lsm_nsexec_alloc)
+BTF_ID(func, bpf_lsm_nsexec_share)
+BTF_ID(func, bpf_lsm_nsexec_clone)
+BTF_ID(func, bpf_lsm_nsexec_kill)
+#endif /* CONFIG_NSEXEC */
 BTF_SET_END(sleepable_lsm_hooks)
 
 BTF_SET_START(untrusted_lsm_hooks)
@@ -422,6 +429,10 @@ BTF_ID(func, bpf_lsm_sk_free_security)
 BTF_ID(func, bpf_lsm_task_free)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_free_security)
+#ifdef CONFIG_NSEXEC
+BTF_ID(func, bpf_lsm_nsexec_alloc)
+BTF_ID(func, bpf_lsm_nsexec_free)
+#endif /* CONFIG_NSEXEC */
 BTF_SET_END(untrusted_lsm_hooks)
 
 bool bpf_lsm_is_sleepable_hook(u32 btf_id)
-- 
2.47.3

