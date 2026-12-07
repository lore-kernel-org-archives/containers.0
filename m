Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618555;
	b=Md43irrAD3A+zvVtEE08pi0tZyXj75ffgho0basvtOcZeUZPL9XcoK8JpWMI8DCD2AbL
	 q7n2DQA4v0Brvk6nSFUK0o5KlBohmt5kCSgxIKA0obVXtsO5wLa2fEgtULUo/LdVbxfnn
	 jM1EsC0YcY31ttwZRwthq1GhBGYdRICkOtX3sScwIJHrjVXoyh+OLPJc9FmpnoWGreS96
	 rwV1IS3o2gUmcqQI1K0VU8Ui0JvodFpIPoz32LuBv+krc2IB4A+r+wTEc2m7pmZj5erzK
	 oq8cjVywXv6e58cTkVJdfcsz/BmJT+qblSsrWQIeRrk3r3M5h4R5c8sn4sIPfiKSfHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618555;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6OaKwv/4PyPlkg3xf+PzI2qLwKdHPEGVw1YkxTcjHr4=;
	b=42hCCkJYd0dOgBa2F7iGcWzXFtNUIoE/S6Q2Fcz1qnaM5iaH81C3zcyybPRheP47xH+0
	 VMLIRFkwTMJXjXprFdV4Xp9FWnKUONFfQ2/VqQTDBoA5RmjOaVFMAnWN91sjPO1T79oRd
	 9Npqd/waQk+8wwXep4yqG7/YJ4S0+pKmS00NSIotY3sJ+qTLr6OY7zH7sdVh20+ZBWsfi
	 eFvXmlQ7qFzCk984t3liqpb91ujJMiLGzcFylzJZj52hIyKaVXz+awAmqoj5A1GTzemdA
	 6vD2iKk9JvJ+Ycq+njmiwfqKwYK5TLTliSYM9maKYq4FJNvjvNPwilssf2VZNExWKTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrQZzSBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C48E260A2631;
	Mon,  7 Dec 2026 04:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrQZzSBs
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E909F1F0093B;
	Mon,  7 Dec 2026 04:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618555;
	bh=6OaKwv/4PyPlkg3xf+PzI2qLwKdHPEGVw1YkxTcjHr4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZrQZzSBswyC8Q34tdIvUyE5sbuMGhH4z1EKFmSWkRrMOvbOB7lVZ1ZFZ3ZaEiOYlq
	 v2NPWZuTBgYpjAbCqteZ9uKKbl7cm9Zw9Ai8/C141f39MecFATRQWwHhqdl/medA6e
	 nYEtlI9dz13zevo7H76egKI2vlQkjG9IzgHv5NIsEEyWY6F+77vzVKFYso1jocumfp
	 6amsxRBoNNBPJg06BlYLCb0MO9Z7PouyFY/BNLnY0fjOq/2X12RdTEJOcXDjS646br
	 RuiHyMBK0PRWTMozYcN+gIWT9uotySwBAGV0vp1mWfe/Wm8PZQgX/p9CvB0Vbjp03b
	 NGxMfGgMv4Fpw==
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
Subject: [RFC PATCH v11 25/29] security: Mediate run creation and entry
Date: Mon,  7 Dec 2026 06:40:38 +0200
Message-ID: <20261207044042.3902629-26-jarkko@kernel.org>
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

Namespace creation hooks see individual namespaces, while task_alloc
cannot identify the destination run. Add runfd_alloc and runfd_clone
so policies can make decisions about the run itself. Signal delivery
uses the task_kill hook for each recipient.

Mark both hooks sleepable for BPF LSM programs, and the newly
allocated run passed to runfd_alloc as untrusted.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/lsm_hook_defs.h |  5 +++++
 include/linux/security.h      | 19 +++++++++++++++++++
 kernel/bpf/bpf_lsm.c          |  7 +++++++
 kernel/runfd.c                | 31 ++++++++++++++++++++++---------
 security/security.c           | 29 +++++++++++++++++++++++++++++
 5 files changed, 82 insertions(+), 9 deletions(-)

diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
index 8ab37fead906..7382031c5996 100644
--- a/include/linux/lsm_hook_defs.h
+++ b/include/linux/lsm_hook_defs.h
@@ -481,3 +481,8 @@ LSM_HOOK(int, 0, bdev_alloc_security, struct block_device *bdev)
 LSM_HOOK(void, LSM_RET_VOID, bdev_free_security, struct block_device *bdev)
 LSM_HOOK(int, 0, bdev_setintegrity, struct block_device *bdev,
 	 enum lsm_integrity_type type, const void *value, size_t size)
+
+#ifdef CONFIG_RUNFD
+LSM_HOOK(int, 0, runfd_alloc, struct run *run, unsigned int flags)
+LSM_HOOK(int, 0, runfd_clone, struct run *run)
+#endif /* CONFIG_RUNFD */
diff --git a/include/linux/security.h b/include/linux/security.h
index bcfc6806413a..4d295e7f5a9b 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -84,6 +84,7 @@ struct audit_krule;
 struct ns_common;
 struct user_namespace;
 struct timezone;
+struct run;
 
 enum lsm_event {
 	LSM_POLICY_CHANGE,
@@ -2477,4 +2478,22 @@ static inline void security_initramfs_populated(void)
 }
 #endif /* CONFIG_SECURITY */
 
+#ifdef CONFIG_RUNFD
+#ifdef CONFIG_SECURITY
+int security_runfd_alloc(struct run *run, unsigned int flags);
+int security_runfd_clone(struct run *run);
+#else
+static inline int security_runfd_alloc(struct run *run,
+				       unsigned int flags)
+{
+	return 0;
+}
+
+static inline int security_runfd_clone(struct run *run)
+{
+	return 0;
+}
+#endif /* CONFIG_SECURITY */
+#endif /* CONFIG_RUNFD */
+
 #endif /* ! __LINUX_SECURITY_H */
diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index d24fa8952c79..f4293547449d 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -405,6 +405,10 @@ BTF_ID(func, bpf_lsm_userns_create)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_setintegrity)
 BTF_ID(func, bpf_lsm_namespace_use)
+#ifdef CONFIG_RUNFD
+BTF_ID(func, bpf_lsm_runfd_alloc)
+BTF_ID(func, bpf_lsm_runfd_clone)
+#endif /* CONFIG_RUNFD */
 BTF_SET_END(sleepable_lsm_hooks)
 
 BTF_SET_START(untrusted_lsm_hooks)
@@ -423,6 +427,9 @@ BTF_ID(func, bpf_lsm_sk_free_security)
 BTF_ID(func, bpf_lsm_task_free)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_free_security)
+#ifdef CONFIG_RUNFD
+BTF_ID(func, bpf_lsm_runfd_alloc)
+#endif /* CONFIG_RUNFD */
 BTF_SET_END(untrusted_lsm_hooks)
 
 bool bpf_lsm_is_sleepable_hook(u32 btf_id)
diff --git a/kernel/runfd.c b/kernel/runfd.c
index 6758bf7ce280..fa36995687be 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -98,11 +98,8 @@ struct run {
 	enum runfd_state	state;
 };
 
-static void runfd_put(struct run *c)
+static void runfd_free(struct run *c)
 {
-	if (!c || !refcount_dec_and_test(&c->usage))
-		return;
-
 	if (c->ns)
 		put_nsproxy(c->ns);
 	if (c->init_pid)
@@ -114,6 +111,14 @@ static void runfd_put(struct run *c)
 	kfree(c);
 }
 
+static void runfd_put(struct run *c)
+{
+	if (!c || !refcount_dec_and_test(&c->usage))
+		return;
+
+	runfd_free(c);
+}
+
 DEFINE_FREE(runfd_put, struct run *, runfd_put(_T))
 
 static __poll_t runfd_poll(struct file *file, poll_table *wait)
@@ -601,20 +606,20 @@ static struct run *runfd_create(unsigned int flags)
 	user_ns = runfd_create_user_ns();
 	if (IS_ERR(user_ns)) {
 		ret = PTR_ERR(user_ns);
-		goto err_put;
+		goto err_free;
 	}
 	c->user_ns = user_ns;
 	ns_ref_active_get(user_ns);
 
 	if (!ns_capable(user_ns, CAP_SYS_ADMIN)) {
 		ret = -EPERM;
-		goto err_put;
+		goto err_free;
 	}
 
 	ns = create_new_namespaces(clone_flags, current, user_ns, NULL);
 	if (IS_ERR(ns)) {
 		ret = PTR_ERR(ns);
-		goto err_put;
+		goto err_free;
 	}
 
 	if (ns->time_ns != ns->time_ns_for_children) {
@@ -625,10 +630,14 @@ static struct run *runfd_create(unsigned int flags)
 	c->ns = ns;
 	nsproxy_ns_active_get(ns);
 
+	ret = security_runfd_alloc(c, flags);
+	if (ret < 0)
+		goto err_free;
+
 	return c;
 
-err_put:
-	runfd_put(c);
+err_free:
+	runfd_free(c);
 	return ERR_PTR(ret);
 }
 
@@ -820,6 +829,10 @@ int runfd_prepare_fork(struct kernel_clone_args *args)
 	if (ret)
 		goto err_forking;
 
+	ret = security_runfd_clone(run);
+	if (ret)
+		goto err_forking;
+
 	args->run_file = no_free_ptr(file);
 	args->nsproxy = run->ns;
 	args->user_ns = run->user_ns;
diff --git a/security/security.c b/security/security.c
index b7d57ca7197e..2d295640f791 100644
--- a/security/security.c
+++ b/security/security.c
@@ -5820,3 +5820,32 @@ void security_initramfs_populated(void)
 {
 	call_void_hook(initramfs_populated);
 }
+
+#ifdef CONFIG_RUNFD
+/**
+ * security_runfd_alloc() - Check permission to create a run
+ * @run: the new run
+ * @flags: creation flags passed to runfd()
+ *
+ * Check permission before a new run is created via runfd(2).
+ *
+ * Return: Returns 0 if permission is granted, otherwise < 0 error code.
+ */
+int security_runfd_alloc(struct run *run, unsigned int flags)
+{
+	return call_int_hook(runfd_alloc, run, flags);
+}
+
+/**
+ * security_runfd_clone() - Check permission to spawn into a run
+ * @run: the target run
+ *
+ * Check permission before a new process is spawned into @run via clone3(2).
+ *
+ * Return: Returns 0 if permission is granted, otherwise < 0 error code.
+ */
+int security_runfd_clone(struct run *run)
+{
+	return call_int_hook(runfd_clone, run);
+}
+#endif /* CONFIG_RUNFD */
-- 
2.47.3

