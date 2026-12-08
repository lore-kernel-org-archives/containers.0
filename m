Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741208;
	b=DuWsF8OZvLgoPHPCi2tD8YoD78tQGPx+CQKJZ/ivxMSAsmwYUtm3kPiKLc+V2b3f20jW
	 J3dLkaWtDU5yBiv92e7Um8FlHnxm1txDqkqqTIMHKmxndb1kU/89G/LReHbFMSgqlcUMk
	 SKsAE3bM46fK4GA6UAuBLpfV3lH6mOmvhzbbVwa94UT8DZZ3rVjs9uMqnvVBeq43UD2HK
	 v540tKnye18vG1rgx7wMxaZcJi/InuZNlhc+yUFAC/moTza0dCx8OhlbOJAau9X/5yAdG
	 qudkmzjvzSAldijUNqtvpTv5Cny2KRt5eJnMfnNiuBpNXUvRHPdG83eY8gntV4yhgOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741208;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xHCG9s+yAHtF3cvaBEHqvZrcrtPrcD4S23kxeXtmbrY=;
	b=yYj+bo4tiXr4D52shUv29MM9LLGT82hrq1iFjeudfvxGKN+6HftzKsux5l4+ssE6v59x
	 mNMycARBDC4PdKIMEDH3kPU/rt5cF0gcadqZmpUIZkA4CbCsc4FsEcPCoYACLMptxPoND
	 jiDir5Gi8+jklJ403+uuEBiJXCtlw0nzrKcuwboLWmT3eJ/gWe1qyV5zJeP82tEHwMAEd
	 QxNmp1F7B65Oe3NhpXvvBULy1HCuLRyhTB+u/yxLDpjZiusRHRS4ebcPyUIOUiq+0NpEV
	 gNRTMC2+hMFK8tasSCHfJ8txPab3tgiQLZS1Ss3/kMQ/U/p7/XQPUUj8csmn77e3TqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hGeZ9/t/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5C7DB606A32D;
	Tue,  8 Dec 2026 14:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGeZ9/t/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 480FA1F00A04;
	Tue,  8 Dec 2026 14:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741208;
	bh=xHCG9s+yAHtF3cvaBEHqvZrcrtPrcD4S23kxeXtmbrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hGeZ9/t/vukpdwrRsQTjl3vFDXYySNmiqsRpekWop+B0hnWDgUQIF/Pbj33T9rc0W
	 MNkdvlh06txumYL2cj0tfETun2fWFRLl/iaiVtzsMsfcKQX55j0TJB+XVyxtJBA5kI
	 iOPYT40AAxjlhfi+KUUG05r6u6dUm3IAEqyZp7ht21o4rtuldL4oiP0hfeZsx4pDUn
	 Q6fg6NpHeqFFNMUkDSjHmufqu9gv0oeufWlmkMB/ct4PsDdHHfKjD4jhJhsu6sqhkn
	 f68KxB+sPcn1GDCNJ3Dpt5EgyZ2x3y+royfMmwDcaypYxCuZpULpGWo1Fo0w72MWKC
	 iMDy9qgwVXr6A==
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
Subject: [RFC PATCH v12 25/30] security: Mediate run creation and entry
Date: Tue,  8 Dec 2026 16:44:55 +0200
Message-ID: <20261208144501.1176622-26-jarkko@kernel.org>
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

Namespace creation hooks see individual namespaces, while task_alloc
cannot identify the destination run. Add runfd_alloc and runfd_clone
so policies can make decisions about the run itself. Signal delivery
uses the task_kill hook for each recipient. Provide read-only accessors
for LSMs to inspect a run's namespaces and creation flags.

Pair runfd_alloc with runfd_free so policies can drop per-run state
on teardown and after a rejected allocation. Mark the allocation and
clone hooks sleepable for BPF LSM programs, and the newly
allocated or dying run passed to runfd_alloc and runfd_free as untrusted.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 include/linux/lsm_hook_defs.h |  6 +++
 include/linux/runfd.h         |  3 ++
 include/linux/security.h      | 24 ++++++++++++
 kernel/bpf/bpf_lsm.c          |  8 ++++
 kernel/runfd.c                | 73 ++++++++++++++++++++++++++---------
 security/security.c           | 43 +++++++++++++++++++++
 6 files changed, 138 insertions(+), 19 deletions(-)

diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
index 8ab37fead906..b7020f412579 100644
--- a/include/linux/lsm_hook_defs.h
+++ b/include/linux/lsm_hook_defs.h
@@ -481,3 +481,9 @@ LSM_HOOK(int, 0, bdev_alloc_security, struct block_device *bdev)
 LSM_HOOK(void, LSM_RET_VOID, bdev_free_security, struct block_device *bdev)
 LSM_HOOK(int, 0, bdev_setintegrity, struct block_device *bdev,
 	 enum lsm_integrity_type type, const void *value, size_t size)
+
+#ifdef CONFIG_RUNFD
+LSM_HOOK(int, 0, runfd_alloc, struct run *run, unsigned int flags)
+LSM_HOOK(void, LSM_RET_VOID, runfd_free, struct run *run)
+LSM_HOOK(int, 0, runfd_clone, struct run *run)
+#endif /* CONFIG_RUNFD */
diff --git a/include/linux/runfd.h b/include/linux/runfd.h
index 11101c3cb3f7..a980da04999f 100644
--- a/include/linux/runfd.h
+++ b/include/linux/runfd.h
@@ -15,12 +15,15 @@ struct kernel_clone_args;
 struct nsproxy;
 struct pid;
 struct pid_namespace;
+struct run;
 struct siginfo;
 struct task_struct;
 
 #ifdef CONFIG_RUNFD
 bool runfd_is_file(struct file *file);
 struct nsproxy *runfd_get_nsproxy(struct file *file);
+const struct nsproxy *runfd_nsproxy(const struct run *run);
+unsigned int runfd_flags(const struct run *run);
 void runfd_copy(struct pid *pid, struct file *file);
 void runfd_exit(struct pid_namespace *pid_ns, struct task_struct *tsk);
 int runfd_send_signal(struct file *file, int sig,
diff --git a/include/linux/security.h b/include/linux/security.h
index bcfc6806413a..b8a2273f8bc3 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -84,6 +84,7 @@ struct audit_krule;
 struct ns_common;
 struct user_namespace;
 struct timezone;
+struct run;
 
 enum lsm_event {
 	LSM_POLICY_CHANGE,
@@ -2477,4 +2478,27 @@ static inline void security_initramfs_populated(void)
 }
 #endif /* CONFIG_SECURITY */
 
+#ifdef CONFIG_RUNFD
+#ifdef CONFIG_SECURITY
+int security_runfd_alloc(struct run *run, unsigned int flags);
+void security_runfd_free(struct run *run);
+int security_runfd_clone(struct run *run);
+#else
+static inline int security_runfd_alloc(struct run *run,
+				       unsigned int flags)
+{
+	return 0;
+}
+
+static inline void security_runfd_free(struct run *run)
+{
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
index d24fa8952c79..4ce43606ca76 100644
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
@@ -423,6 +427,10 @@ BTF_ID(func, bpf_lsm_sk_free_security)
 BTF_ID(func, bpf_lsm_task_free)
 BTF_ID(func, bpf_lsm_bdev_alloc_security)
 BTF_ID(func, bpf_lsm_bdev_free_security)
+#ifdef CONFIG_RUNFD
+BTF_ID(func, bpf_lsm_runfd_alloc)
+BTF_ID(func, bpf_lsm_runfd_free)
+#endif /* CONFIG_RUNFD */
 BTF_SET_END(untrusted_lsm_hooks)
 
 bool bpf_lsm_is_sleepable_hook(u32 btf_id)
diff --git a/kernel/runfd.c b/kernel/runfd.c
index 8621e7c3ff23..f2e0670d87ca 100644
--- a/kernel/runfd.c
+++ b/kernel/runfd.c
@@ -91,11 +91,33 @@ struct run {
 	enum runfd_state	state;
 };
 
-static void runfd_put(struct run *c)
+/**
+ * runfd_nsproxy() - Inspect the namespaces of a run from a runfd LSM hook
+ * @run: the run passed to the hook
+ *
+ * The namespace set is stable for the duration of a runfd_alloc, runfd_free
+ * or runfd_clone hook. The caller must not modify or retain the result.
+ *
+ * Return: The run's borrowed namespace set.
+ */
+const struct nsproxy *runfd_nsproxy(const struct run *run)
 {
-	if (!c || !refcount_dec_and_test(&c->usage))
-		return;
+	return run->ns;
+}
 
+/**
+ * runfd_flags() - Inspect the creation flags of a run from a runfd LSM hook
+ * @run: the run passed to the hook
+ *
+ * Return: The flags passed to runfd().
+ */
+unsigned int runfd_flags(const struct run *run)
+{
+	return run->flags;
+}
+
+static void runfd_free(struct run *c)
+{
 	if (c->ns)
 		put_nsproxy(c->ns);
 	if (c->init_pid)
@@ -107,6 +129,15 @@ static void runfd_put(struct run *c)
 	kfree(c);
 }
 
+static void runfd_put(struct run *c)
+{
+	if (!c || !refcount_dec_and_test(&c->usage))
+		return;
+
+	security_runfd_free(c);
+	runfd_free(c);
+}
+
 static __poll_t runfd_poll(struct file *file, poll_table *wait)
 {
 	struct run *run = file->private_data;
@@ -535,20 +566,20 @@ static struct run *runfd_create(unsigned int flags)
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
@@ -559,10 +590,16 @@ static struct run *runfd_create(unsigned int flags)
 	c->ns = ns;
 	nsproxy_ns_active_get(ns);
 
+	ret = security_runfd_alloc(c, flags);
+	if (ret < 0)
+		goto err_security;
+
 	return c;
 
-err_put:
-	runfd_put(c);
+err_security:
+	security_runfd_free(c);
+err_free:
+	runfd_free(c);
 	return ERR_PTR(ret);
 }
 
@@ -747,23 +784,21 @@ int runfd_prepare_fork(struct kernel_clone_args *args)
 	}
 
 	ret = runfd_check_namespaces(run);
-	if (ret)
-		goto err_forking;
-
-	ret = runfd_check_namespace_use(run);
-	if (ret)
-		goto err_forking;
+	if (!ret)
+		ret = runfd_check_namespace_use(run);
+	if (!ret)
+		ret = security_runfd_clone(run);
+	if (ret) {
+		if (bootstrapping)
+			runfd_abort(run);
+		return ret;
+	}
 
 	args->run_file = no_free_ptr(file);
 	args->nsproxy = run->ns;
 	args->user_ns = run->user_ns;
 	args->run_bootstrapping = bootstrapping;
 	return 0;
-
-err_forking:
-	if (bootstrapping)
-		runfd_abort(run);
-	return ret;
 }
 
 int runfd_finish_fork(struct kernel_clone_args *args,
diff --git a/security/security.c b/security/security.c
index b7d57ca7197e..a9be3bc01f7d 100644
--- a/security/security.c
+++ b/security/security.c
@@ -5820,3 +5820,46 @@ void security_initramfs_populated(void)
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
+ * security_runfd_free() - Discard security state for a run
+ * @run: the run being freed
+ *
+ * Also called if a runfd_alloc hook rejects the run, to release state
+ * that an earlier hook may have allocated.
+ */
+void security_runfd_free(struct run *run)
+{
+	call_void_hook(runfd_free, run);
+}
+
+/**
+ * security_runfd_clone() - Check permission to spawn into a run
+ * @run: the target run
+ *
+ * Check permission before a new process is spawned into @run via clone3(2).
+ * Other operations on the run's namespaces are governed by namespace policy,
+ * independently of this hook.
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

