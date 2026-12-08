Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741158;
	b=XMdTVyOwTSa8TXFEVPvNktTS51WjCFxF9O7ilxXocXcOCAJxpWYA7PdSEMSprTTVEoo2
	 7m9AlD8n1y4YxE8oBTq9VkVtUTiKAXHsY2MVXpp/arEOZT1IRMPMqthWmLywgaxMqK0SP
	 SvzqdnvCsGir6wxKpPusT5NRC5R29BOEO7lBMCaQGcngJyycAbmfb5PO20sLCKQiB2L7D
	 kTPDPr7FnF4FLjoFbb409WbHcjGg0sUMP9RBDaHi4dn09d+NKX/Pz2KMHLUoI/DG6bU4Q
	 R4hUyKp7gEP+BUnLrXiXQVoRawVxiVK96Uetr/PET3J652wyqjQREMIq8TaN2ahwL6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741158;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aQawgbP1d7+5UN6XzYk+1VNCjWDpMH8ru9DwslprICo=;
	b=wsIWdvM97h6kfpih6hv4KywTMohkQn6Rkpok/0Z6JZpKrJO0frSWMfS7CcfMfI2+22QK
	 ppI7I2SaYwzWB169VqTHYYVMFVrYq4jGCy6T5sDqm5piOUwH1V0yfQoqkB0e3jfAGxz0D
	 Lp6h+MoR7UgdchLdQvGRJYhhriIG9WoHeTxYH7YiLq73eZwJLN0Ah+xRPnukpqIA+Gv5u
	 8xRFui36gHM4BHa2Lnj6JLEfv8Pcedo9z9OAhgM+7fccvFhz7THDYq/8oaWe3njOeZqNo
	 l2irUHvAykrdAbLUI9KThuWJGgDnYohD7Wtyoy3qFXAibxenkp7PZ+VazP13IKlAJcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWenxe3v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F2222606A68C;
	Tue,  8 Dec 2026 14:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWenxe3v
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1C4DB1F0092B;
	Tue,  8 Dec 2026 14:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741157;
	bh=aQawgbP1d7+5UN6XzYk+1VNCjWDpMH8ru9DwslprICo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fWenxe3vWp+x2s12kBZesI6exCNeVjlAccmZa/xi9X3MIRhkWytnJsl1pVCmilO3s
	 bDYEWXw1fLAchVB3tLu3gL0BaTwSwBigXzFMqLkNFjjo0GPyyAhQ3ulm6msCPTYKxp
	 Thp7a8m1vL1qhSXQeQ1qPRzFS37uFdNwPMl0KLKDw0CpCSrkmSDh1Okd/2LwiPSAv1
	 ejF4KUNvVyErZMuK2gFndBEaa0n3/uaZcRmKFMpFTpEmI/nHssGB4hsiyzXsS9jx84
	 jvzHqpQV5gtmekENfh8mCxPz0e+2rlLZL01ozYQrchsoax+wqITMyTCCLjRf1H1WXg
	 2MyVQoWsfH9eQ==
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
Subject: [RFC PATCH v12 12/30] landlock: Use the common namespace use hook
Date: Tue,  8 Dec 2026 16:44:42 +0200
Message-ID: <20261208144501.1176622-13-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208144501.1176622-1-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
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
 Documentation/admin-guide/LSM/landlock.rst |  3 ++-
 Documentation/trace/events-landlock.rst    |  5 +++--
 security/landlock/ns.c                     | 16 ++++++----------
 tools/testing/selftests/landlock/ns_test.c |  9 ++++-----
 4 files changed, 15 insertions(+), 18 deletions(-)

diff --git a/Documentation/admin-guide/LSM/landlock.rst b/Documentation/admin-guide/LSM/landlock.rst
index a79912e8a684..12d1564cf82b 100644
--- a/Documentation/admin-guide/LSM/landlock.rst
+++ b/Documentation/admin-guide/LSM/landlock.rst
@@ -73,7 +73,8 @@ AUDIT_LANDLOCK_ACCESS
           :manpage:`open_tree(2)`, or :manpage:`fsmount(2)`, or joining via
           :manpage:`setns(2)`);
           ``namespace_op`` is ``create`` for construction or ``enter`` for
-          :manpage:`setns(2)`.  These values describe semantic namespace hooks,
+          use of an existing namespace, for example through :manpage:`setns(2)`.
+          These values describe semantic namespace hooks,
           not exact system calls.  ``namespace_type`` indicates the type (hex
           ``CLONE_NEW*`` bitmask), and ``namespace_id`` identifies the namespace
           object.  For a denied creation, the new namespace never becomes
diff --git a/Documentation/trace/events-landlock.rst b/Documentation/trace/events-landlock.rst
index 0647a87677a1..c04678717c31 100644
--- a/Documentation/trace/events-landlock.rst
+++ b/Documentation/trace/events-landlock.rst
@@ -189,8 +189,9 @@ a member already present still emits an event.
 ``landlock_deny_permission_namespace`` reports ``namespace_op`` as ``create``
 for namespace construction, for example through :manpage:`clone(2)`,
 :manpage:`clone3(2)`, :manpage:`unshare(2)`, :manpage:`open_tree(2)`, or
-:manpage:`fsmount(2)`, and ``enter`` for :manpage:`setns(2)`.  These values
-describe the semantic namespace hook, not the exact system call.
+:manpage:`fsmount(2)`, and ``enter`` for use of an existing namespace, for
+example through :manpage:`setns(2)`. These values describe the semantic
+namespace hook, not the exact system call.
 ``namespace_type`` is the denied raw ``CLONE_NEW*`` value.  For a denied
 creation, ``namespace_id`` is allocated for the new namespace, which never
 becomes reachable, so its ID is not directly visible from user space.  For a
diff --git a/security/landlock/ns.c b/security/landlock/ns.c
index 3d443599b16f..92b94376757b 100644
--- a/security/landlock/ns.c
+++ b/security/landlock/ns.c
@@ -11,7 +11,6 @@
 #include <linux/lsm_hooks.h>
 #include <linux/ns/ns_common_types.h>
 #include <linux/ns_common.h>
-#include <linux/nsproxy.h>
 #include <uapi/linux/landlock.h>
 
 #include "cred.h"
@@ -89,14 +88,12 @@ static const struct access_masks ns_permission = {
 /**
  * check_ns_type - Check namespace use permission
  *
- * @ns: The namespace being allocated or installed.
+ * @ns: The namespace being created or used.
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
index 52206ad94eca..6431116c73a0 100644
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
@@ -1358,7 +1357,7 @@ FIXTURE_TEARDOWN(setns_cross_process)
  * LANDLOCK_PERMISSION_NAMESPACE_USE denying UTS, the rule-based check applies
  * regardless of which process created the namespace.  This fixture exercises
  * only CLONE_NEWUTS; the same enforcement applies to every namespace type (see
- * hook_namespace_install() in security/landlock/ns.c), so per-type variants
+ * hook_namespace_use() in security/landlock/ns.c), so per-type variants
  * would not exercise different code paths.
  */
 TEST_F(setns_cross_process, setns)
-- 
2.47.3

