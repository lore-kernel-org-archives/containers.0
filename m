Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741142;
	b=vFxKvooviR5Q//1eU35SyiXhBmUzQDsp6ys2X5NnRfbqK7dqjr6zOB7LB/HlKoFUI7EU
	 yk96VdUYy6alTLMtIVYIqnXCWn5Zw3AS9QOslnFqI8gjRBh8jlIxqIijEigK8wQ2CeFNm
	 8s+5N+thSLRu8pyMy+ev+xWKcc1sJPcsQybB6z0EXsmRASB7v8n/1I6baHIqETwDi8Y9e
	 z1/WBrg3/nkRbneGmFIEGq8ZJllZ3B/GTBB6mQTG64kR5BpHPX77Hbyd/klMBHKYx1hMv
	 WeY4QcIA1YSEOLN69wdGIfcApFMNrf1MFJzIv0rywmA6HNftwvdbSB7InYxP+0ApiFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wvy/9I9tW2OUD8Dca+qmbvjQN+lCkoqlLVI2hChesSw=;
	b=PdnpkLZ15Lq51+gwQU1LFHekRfRTqeG1bWqhS8xV+Z5tTs/VzRKjyRFCQ2+pEf6h5LOP
	 zepDT7jzKWoVzq1Ed78eDTTHv5OT7Wvy1WeQCfnHyXtR660xanuyR8f5gWGdxmS+CSwsl
	 DaO2Y/SA8lN9lWApSpRTM12EzTGFdQts489IO45YG9fvOokUAyXGrClfZp57MgqaZ5PLu
	 V0FwR8TtthTcfuWbUCac29JyTqnC0sS+lb7G7Ipw7y24t1hjkxg+UgAq42GiQSzveRPOk
	 w0UZM73wFcjzoTu5dDUsTZd/Qap1lB/NO2OJnYvgYf4T4KOf/6Zr6y0dVITGIzvbVJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRGQGAFw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7D773606A32F;
	Tue,  8 Dec 2026 14:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRGQGAFw
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A17331F00A12;
	Tue,  8 Dec 2026 14:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741142;
	bh=wvy/9I9tW2OUD8Dca+qmbvjQN+lCkoqlLVI2hChesSw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cRGQGAFwCgcmlOxGN1YJ7F8Ok+qA1SQTEP0OHBWgSWoysKuGVtqntYpn1I09b2j8/
	 izMTxCuJMHRiMQ5zgUAiH9LcFdk1UY7RiicnzXxg5zc8AG6q9D6RSouwMNP8yEirjK
	 /sFvGxVGBfRQRjsw5cxhUlt+1aecfIwdX530gldHccM+D8yImDsKQ2cSzEGE1pgsTy
	 ujduVpq24yuJwqIGyZX4Td5hFqsuAbRoqj5nJxj+qgbx0k8u+cy+TAUT6sKClV/9KH
	 aKPJZuyV8zyaRh4VkYCZ/XIDo9+0rg2yw6fRQlIDLHmQ+DkbH2oF9FhEGlAFvadwQ0
	 rla92ev6UZPHA==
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
Subject: [RFC PATCH v12 08/30] apparmor: Mediate MOVE_MOUNT_CLONE as recursive bind
Date: Tue,  8 Dec 2026 16:44:38 +0200
Message-ID: <20261208144501.1176622-9-jarkko@kernel.org>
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

When move_mount() is invoked with MOVE_MOUNT_CLONE, the source mount is
recursively loopback-cloned from the caller's mount namespace into a
target mount namespace file descriptor rather than moved or attached
from a detached anonymous mount.

Pass flags through aa_move_mount(), mediate MOVE_MOUNT_CLONE as
MS_BIND | MS_REC while keeping from_path, reject detached or foreign
MOVE_MOUNT_CLONE sources with -EINVAL. Keep existing chroot and
disconnected-path policy for the destination.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 security/apparmor/include/mount.h |  2 +-
 security/apparmor/lsm.c           |  2 +-
 security/apparmor/mount.c         | 20 +++++++++++++-------
 3 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/security/apparmor/include/mount.h b/security/apparmor/include/mount.h
index 46834f828179..d771ee240d42 100644
--- a/security/apparmor/include/mount.h
+++ b/security/apparmor/include/mount.h
@@ -43,7 +43,7 @@ int aa_move_mount_old(const struct cred *subj_cred,
 		      const char *old_name);
 int aa_move_mount(const struct cred *subj_cred,
 		  struct aa_label *label, const struct path *from_path,
-		  const struct path *to_path);
+		  const struct path *to_path, unsigned int flags);
 
 int aa_new_mount(const struct cred *subj_cred,
 		 struct aa_label *label, const char *dev_name,
diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index aefa71bc1cd2..797944de8273 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -751,7 +751,7 @@ static int apparmor_move_mount(const struct path *from_path,
 	label = __begin_current_label_crit_section(&needput);
 	if (!unconfined(label))
 		error = aa_move_mount(current_cred(), label, from_path,
-				      to_path);
+				      to_path, flags);
 	__end_current_label_crit_section(label, needput);
 
 	return error;
diff --git a/security/apparmor/mount.c b/security/apparmor/mount.c
index 4ed7b9136beb..d246491bf293 100644
--- a/security/apparmor/mount.c
+++ b/security/apparmor/mount.c
@@ -423,30 +423,36 @@ int aa_mount_change_type(const struct cred *subj_cred,
 
 int aa_move_mount(const struct cred *subj_cred,
 		  struct aa_label *label, const struct path *from_path,
-		  const struct path *to_path)
+		  const struct path *to_path, unsigned int flags)
 {
 	struct aa_profile *profile;
 	char *to_buffer = NULL, *from_buffer = NULL;
+	unsigned long mnt_flags = (flags & MOVE_MOUNT_CLONE) ?
+				  (MS_BIND | MS_REC) : MS_MOVE;
 	int error;
 	DEFINE_AUDIT_MOUNT(ad, OP_MOUNT, subj_cred);
-	ad.mnt.flags = MS_MOVE;
+	ad.mnt.flags = mnt_flags;
 
 	AA_BUG(!label);
 	AA_BUG(!from_path);
 	AA_BUG(!to_path);
 
+	if (!our_mnt(from_path->mnt)) {
+		if (flags & MOVE_MOUNT_CLONE)
+			return -EINVAL;
+		/* moving a mount detached from the namespace */
+		from_path = NULL;
+	}
+
 	to_buffer = aa_get_buffer(false);
 	from_buffer = aa_get_buffer(false);
 	error = -ENOMEM;
 	if (!to_buffer || !from_buffer)
 		goto out;
 
-	if (!our_mnt(from_path->mnt))
-		/* moving a mount detached from the namespace */
-		from_path = NULL;
 	error = fn_for_each(label, profile,
 			match_mnt(profile, to_path, to_buffer, from_path,
-				  from_buffer, NULL, MS_MOVE, NULL, false,
+				  from_buffer, NULL, mnt_flags, NULL, false,
 				  &ad));
 out:
 	aa_put_buffer(to_buffer);
@@ -467,7 +473,7 @@ int aa_move_mount_old(const struct cred *subj_cred, struct aa_label *label,
 	if (error)
 		return error;
 
-	error = aa_move_mount(subj_cred, label, &old_path, path);
+	error = aa_move_mount(subj_cred, label, &old_path, path, 0);
 	path_put(&old_path);
 
 	return error;
-- 
2.47.3

