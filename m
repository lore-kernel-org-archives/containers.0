Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741154;
	b=3IwWLafB9nphbNvDubDTblkSG+zGikfKqPc+rVLqK5rRf6SZfDoeKzoVeJ+jV4I6WHAz
	 6xsyX9oaI2yvG2ICb4G47VhU/tJYynRPMglx/HfN8Kt31vjtEv/ASeMtHuO6NkIX7Mlb+
	 RiZXKWojvZwT+dJOBF6FYBCH4jAcmtol/bKA9O7++XKpaeogbiOW8DKIfWkavXL/m7vGg
	 xlMu4ihRZF9awcGkX/l4x+fcgCVxS2qcklxC9rDJitznBud623Vcl2XrbJVMp0aB8YsWi
	 +YN6sFaCvIbLIdc+gYix2JM070cmtcQALC9u2ZpSgGFbcVD3Ic/dQ94yhrHUSAc/4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EQI5DJDVoM8q7VIzjz0Lf2Km73pYlePVofotCKu786Y=;
	b=2jMzS7CMYx/ejs1DtOby+sN2Os4bAU7QhfIiSbUld6VYCDT4NxzgMAYPD1MuqzJ3gLnH
	 jttWG57MhSo0ibcBL//hB5IyFoZofQYzipKFAGfzaWavJzE9WjnnvOUMyG52RU3VvUn8E
	 tx5/zZinNulNYLK26fOmFsMjWY3N91x7lyuSHySRsWd50oAC1dBgtt9n5kFna1uf5ImjL
	 zpUv29eUUNZVK5guby7ZMrTzIQPVINDRNIVuSF0DjjMXcltJlV6nX2pQqeJ/Pl8gEHYNG
	 VNI7zjXYKxxzMW/GRc/HdQDFixbAW+w0+ZO6MnjBzlEnLh4mklXYeuo658GAL8ThwBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzyt6kEM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0BABB606A335;
	Tue,  8 Dec 2026 14:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzyt6kEM
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2FC3A1F00A11;
	Tue,  8 Dec 2026 14:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741153;
	bh=EQI5DJDVoM8q7VIzjz0Lf2Km73pYlePVofotCKu786Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lzyt6kEMzlMlubQQpRE0dNSGG0U2XbVv1pR0e6ZyokKa6LHt1+ofC6CpsoJD/kZGV
	 uYODnBPGeJfLcP9JBRLGxXMpGrAAdrbVo0V6TOyPWzLkvIi6iAaow6iDhCzzkWbPVn
	 p+/CiZ9q4xEVQ/qAn1Ihb0HDn9DkYPvNI3YW3L66AsWpDDd9JW1ee+QvNy6QNcw9KZ
	 w6jZzbKVapKf0KUHVGNyZ1n+XT+TX1039A/8OeEGYDrkbWiR/hy8zJmxLJ5vOUdJld
	 pdgrve4ZocmO/JtrtHNk5kfSdri84NxKDBG2V3lX134dfu+iCCuAWkVBjBSjqyuY54
	 1gS7EzOpiywcg==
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
Subject: [RFC PATCH v12 11/30] security: Add namespace_use hook
Date: Tue,  8 Dec 2026 16:44:41 +0200
Message-ID: <20261208144501.1176622-12-jarkko@kernel.org>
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

namespace_install is called only from setns() and receives the nsset
being configured, so policies cannot use it to mediate other ways of
using an existing namespace that do not go through setns().

Add a namespace_use hook that takes only the namespace, call it from
security_namespace_install() before namespace_install, and mark it
sleepable for BPF LSM programs.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/namespace.c                |  5 +++++
 include/linux/lsm_hook_defs.h |  1 +
 include/linux/security.h      |  6 ++++++
 kernel/bpf/bpf_lsm.c          |  1 +
 security/security.c           | 20 ++++++++++++++++++++
 5 files changed, 33 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 8ec9d82547f5..58fdbd88f6e3 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -4987,6 +4987,11 @@ static int move_mount_mntns(int from_dfd, const char __user *from_pathname,
 		return -EPERM;
 	if (current_chrooted() && !ns_capable(current_user_ns(), CAP_SYS_CHROOT))
 		return -EPERM;
+	if (target_mnt_ns != current->nsproxy->mnt_ns) {
+		ret = security_namespace_use(ns);
+		if (ret)
+			return ret;
+	}
 
 	is_root = to_name->name[0] == '/' && to_name->name[1] == '\0';
 	if (is_root) {
diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
index 005a350681c3..8ab37fead906 100644
--- a/include/linux/lsm_hook_defs.h
+++ b/include/linux/lsm_hook_defs.h
@@ -269,6 +269,7 @@ LSM_HOOK(int, 0, userns_create, const struct cred *cred)
 LSM_HOOK(int, 0, namespace_init, struct ns_common *ns)
 LSM_HOOK(void, LSM_RET_VOID, namespace_free, struct ns_common *ns)
 LSM_HOOK(int, 0, namespace_install, const struct nsset *nsset, struct ns_common *ns)
+LSM_HOOK(int, 0, namespace_use, struct ns_common *ns)
 LSM_HOOK(int, 0, ipc_permission, struct kern_ipc_perm *ipcp, short flag)
 LSM_HOOK(void, LSM_RET_VOID, ipc_getlsmprop, struct kern_ipc_perm *ipcp,
 	 struct lsm_prop *prop)
diff --git a/include/linux/security.h b/include/linux/security.h
index 9c8f8da83251..bcfc6806413a 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -550,6 +550,7 @@ int security_create_user_ns(const struct cred *cred);
 int security_namespace_init(struct ns_common *ns);
 void security_namespace_free(struct ns_common *ns);
 int security_namespace_install(const struct nsset *nsset, struct ns_common *ns);
+int security_namespace_use(struct ns_common *ns);
 int security_ipc_permission(struct kern_ipc_perm *ipcp, short flag);
 void security_ipc_getlsmprop(struct kern_ipc_perm *ipcp, struct lsm_prop *prop);
 int security_msg_msg_alloc(struct msg_msg *msg);
@@ -1457,6 +1458,11 @@ static inline void security_namespace_free(struct ns_common *ns)
 {
 }
 
+static inline int security_namespace_use(struct ns_common *ns)
+{
+	return 0;
+}
+
 static inline int security_namespace_install(const struct nsset *nsset,
 					     struct ns_common *ns)
 {
diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..d24fa8952c79 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -404,6 +404,7 @@ BTF_ID(func, bpf_lsm_task_setscheduler)
 BTF_ID(func, bpf_lsm_userns_create)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_setintegrity)
+BTF_ID(func, bpf_lsm_namespace_use)
 BTF_SET_END(sleepable_lsm_hooks)
 
 BTF_SET_START(untrusted_lsm_hooks)
diff --git a/security/security.c b/security/security.c
index c93c94103d2e..edef3bb3b939 100644
--- a/security/security.c
+++ b/security/security.c
@@ -3431,6 +3431,20 @@ void security_namespace_free(struct ns_common *ns)
 	ns->ns_security = NULL;
 }
 
+/**
+ * security_namespace_use() - Check permission to use an existing namespace
+ * @ns: the namespace being used
+ *
+ * Check permission before allowing an existing namespace to be used, such as
+ * by installing it via setns(2).
+ *
+ * Return: Returns 0 if permission is granted, otherwise < 0 error code.
+ */
+int security_namespace_use(struct ns_common *ns)
+{
+	return call_int_hook(namespace_use, ns);
+}
+
 /**
  * security_namespace_install() - Check permission to install a namespace
  * @nsset: the target nsset being configured
@@ -3443,6 +3457,12 @@ void security_namespace_free(struct ns_common *ns)
  */
 int security_namespace_install(const struct nsset *nsset, struct ns_common *ns)
 {
+	int ret;
+
+	ret = security_namespace_use(ns);
+	if (ret)
+		return ret;
+
 	return call_int_hook(namespace_install, nsset, ns);
 }
 
-- 
2.47.3

