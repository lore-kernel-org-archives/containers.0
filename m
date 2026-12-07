Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618504;
	b=v4wyfmJ13NlrX5RXZRIM84NzsFthn1YTwNcGERwJQ0IgaxIXLoM4N1Rj+AWr6Ac/w/JF
	 bFTMLUmf+sQdfrKu75LRgEV/N0/AKQDz1GYdz76zF6ZJhh9n6IgDpv5nOzBCKHBAXznu3
	 vKw7l6T1Lm1xIprwrRostTPRgVP5GXERKQwyzH3QcN5bKKf7LdurE1Vv8je22llXEe0DI
	 at86+diybgYontMkDahFOs8smcbnx20KwPdhSOIXYOIM9/gC2XyUcMST77vyNtPeIGKuE
	 IOaO6Tw8PMNKIDZ99vlL2yaTknEds6GN1mJJeTd5g5bLsgV7D3KHpJnSU/NmAZfARrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JGcAxv3B4Ukf6aB19bcdEvZ73nOfYRZM6r8gQKkn178=;
	b=Tz2K+bHkvYklOaJ0TTM8l52tVLty2k6z9Mw6HO7LhGjDo2mf2U95gvy+pyDYs6NMrNyk
	 cuJzKeUcnXMJ8Qz5O8sZ3nBupguVLexdjgPhPQxClobB2N+U6HAMdVCAvOCpq9s7h4xdC
	 rWteXOfG9LYqng9fhiaOGpb18R9y690ZlNo3LmuPkdAviaTUoY+oBAmjSdk3fPYJ5LICu
	 nuPrM0p1KQF3aT92HXbIalqT37SAS/nu4ZOTE5vOKsyqNemkvZih94JHOF5YaTOkGGT7/
	 lQyoijm4MD1wf6u4/D6X8pUzfRxhVRyEkt9K6UGLHr/C851BlRPDwVlWos/pb8vmMtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkChCLcK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3E7C5606A6B0;
	Mon,  7 Dec 2026 04:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkChCLcK
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 684AE1F0093B;
	Mon,  7 Dec 2026 04:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618504;
	bh=JGcAxv3B4Ukf6aB19bcdEvZ73nOfYRZM6r8gQKkn178=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SkChCLcK97++shvSZMO/3aWW+rjzgCnbiFs5RmRJhyEd67DdJMDOGM9v/1c/pxeCn
	 nQ3FMKGnfx2Uvu14oGnudcq/OkJ91DDHxMEBG4ZFQDCh8BLDX1JrXJBSRiJIuoL7TT
	 ld1Jx2SKfaedMrqOzRvDAEsD8qB7seUv15Rdlst9ctgwoxhGrVfe2gsp+8JLGbyhHe
	 CPk/L6E09kjsz+ZCQz5VDlHJUB2WRLjH1jV/eYTLHobm8mO+p4HxG6Gr1pUwAKtqrq
	 WpeCR6q1WK7X7U0tzBAFKVFQmN0eyh+l8jTXWACzZJIe0XWdRs0HPeFYy49AnjgvED
	 xvrfEn/vSKAcw==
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
Subject: [RFC PATCH v11 12/29] landlock: Use the common namespace use hook
Date: Mon,  7 Dec 2026 06:40:25 +0200
Message-ID: <20261207044042.3902629-13-jarkko@kernel.org>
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

Landlock checks namespace use in namespace_install, which covers only
setns(). Move the check to namespace_use so it covers every path that
uses an existing namespace.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/landlock/ns.c                     | 14 +++++---------
 tools/testing/selftests/landlock/ns_test.c |  7 +++----
 2 files changed, 8 insertions(+), 13 deletions(-)

diff --git a/security/landlock/ns.c b/security/landlock/ns.c
index 3d443599b16f..44999f21e163 100644
--- a/security/landlock/ns.c
+++ b/security/landlock/ns.c
@@ -11,7 +11,6 @@
 #include <linux/lsm_hooks.h>
 #include <linux/ns/ns_common_types.h>
 #include <linux/ns_common.h>
-#include <linux/nsproxy.h>
 #include <uapi/linux/landlock.h>
 
 #include "cred.h"
@@ -92,11 +91,9 @@ static const struct access_masks ns_permission = {
  * @ns: The namespace being allocated or installed.
  * @request_type: Namespace operation reported on denial.
  *
- * Shared check for namespace_init (creation via clone(2), unshare(2),
- * open_tree(2), or fsmount(2)) and namespace_install (use via setns(2)): denies
- * when the namespace type is not in the domain's allowed set.  At allocation
- * time @ns->ns_id is already set even though the namespace is not reachable
- * from user space yet.
+ * Shared check for namespace creation and use. Denies when the namespace
+ * type is outside the domain's allowed set. At allocation time @ns->ns_id
+ * is already set even though the namespace is unreachable from user space.
  *
  * Return: 0 if allowed, -EPERM if denied.
  */
@@ -135,15 +132,14 @@ static int hook_namespace_init(struct ns_common *const ns)
 	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_CREATE);
 }
 
-static int hook_namespace_install(const struct nsset *const nsset,
-				  struct ns_common *const ns)
+static int hook_namespace_use(struct ns_common *const ns)
 {
 	return check_ns_type(ns, LANDLOCK_REQUEST_NAMESPACE_ENTER);
 }
 
 static struct security_hook_list landlock_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(namespace_init, hook_namespace_init),
-	LSM_HOOK_INIT(namespace_install, hook_namespace_install),
+	LSM_HOOK_INIT(namespace_use, hook_namespace_use),
 };
 
 __init void landlock_add_ns_hooks(void)
diff --git a/tools/testing/selftests/landlock/ns_test.c b/tools/testing/selftests/landlock/ns_test.c
index 52206ad94eca..8baced1cd794 100644
--- a/tools/testing/selftests/landlock/ns_test.c
+++ b/tools/testing/selftests/landlock/ns_test.c
@@ -768,10 +768,9 @@ TEST_F(ns_create, clone3)
 }
 
 /*
- * setns exercises the namespace install path: validate_ns() ->
- * security_namespace_install() -> hook_namespace_install().  This is a
- * different LSM hook than creation, so it must be tested separately for each
- * type.
+ * setns exercises the common namespace use hook via
+ * security_namespace_install().  This is a different LSM hook than creation,
+ * so it must be tested separately for each type.
  *
  * Mount namespace setns requires both CAP_SYS_ADMIN and CAP_SYS_CHROOT (checked
  * by mntns_install), so the allowed variant sets both.
-- 
2.47.3

