Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478528;
	b=QRrb5u4NfUO6j/HWnZAMmwSWRpEdqck6tJOAgLQQMFzqgfVrfKopTLTFPY2DUcE0fHwT
	 hD6Odo+y5kwKqH44oiD9zERPkrFcMsMwZDg/dHZEHGpVD/rePseCNXLu6gMuDqV3Wkvoe
	 AJ0wdb1q/sNVA2EwCYtSZs+72BxOJPSX4ktmOXXAZsJImHZnZNm7Xtn6MQZLMTmLhgvvF
	 ZYae6B9PbPaHnsu5xYDPXiEYyXrTEDMJrQHWiHXqrON1MMb+ZkwCJ0zdAc8PQIQlq81VL
	 QWmnp38qFQ98pHhDRI/CVSD4OKY7UYIQZ4o3nG5gMDZTVm/h26+jCuTvAMZjkW+3McA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478528;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yVYVZZ8pY/J1Vanmj1viQLvMWajMiVEVtWNGszg/dAA=;
	b=INgv6QiipgkMWiWL1Dk314Ft1I2Es7JZlh2Ssa4Cw5NXW6vJiaQrPyiIsWb6xQwiEoEZ
	 Yx87t2in1VeK8yha8xAamrMlpOew81ftEDhNNEXb9DyN5JW2IaYv7W5D1YO4iWyilQiUz
	 rtAYuky4W6d+zNS09tPSUsp1LC1o3+QHXe91oxmyXT8H4ENsc8YEWK+iqcjgZIvkcmnCk
	 HzFewj+na0A1PWfwLCSl+SakJBVI+/mW4ZDEmbTrslHPMuygYCfcDIS4SlKIOAvXy/abX
	 5FZNRu0ldb3xOe0m37LqmBfXGKtrxCxJff+FR6POMRVhUzAd8J/kQPuVPFPvAxm0U+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKhvieZC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DFEA9606A32F;
	Sat,  5 Dec 2026 13:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKhvieZC
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 158041F00A07;
	Sat,  5 Dec 2026 13:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478527;
	bh=yVYVZZ8pY/J1Vanmj1viQLvMWajMiVEVtWNGszg/dAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cKhvieZCXTkukzsq3WGokSIrB83BUFmHE2Y6kOYIikJsoq88PboISvAWwjut5taVV
	 YREfAH9W06b0mMlcA0SBxqshYZCj6mU5X4gohDAtVTPib0a4GqwuIk67UpQHBHaD+i
	 APsQMLGyaR1nIFoqAP/Lshklg8i4yZFxTIXClWNuwSr3V0C36vCvHrccvOKvc8VsHd
	 7jYAe75jOlmlVaankak0vdw2TMbNiCPYKu5hraztm5I2x7dAKxfzRVBunrzrl3U/uc
	 8xyiOJsdgZi0EHyiKnFlOu8tFpVJhW0nvFBhgHEnPoTepbDZ36WO/1tcgKJCWyZ20Q
	 /5v1GjIgotGmg==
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
Subject: Re: [RFC PATCH v10 08/28] apparmor: Mediate MOVE_MOUNT_CLONE as recursive bind
Date: Sat,  5 Dec 2026 15:48:38 +0200
Message-ID: <20261205134838.1870105-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-9-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org> <20261205032633.1702772-9-jarkko@kernel.org>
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

diff --git a/security/apparmor/include/path.h b/security/apparmor/include/p=
ath.h
index 22f420d54950..250812a77e11 100644
--- a/security/apparmor/include/path.h
+++ b/security/apparmor/include/path.h
@@ -23,7 +23,6 @@ enum path_flags {
=20
 	PATH_DELEGATE_DELETED =3D 0x10000, /* delegate deleted files */
 	PATH_MEDIATE_DELETED =3D 0x20000,	 /* mediate deleted paths */
-	PATH_TARGET_MNTNS =3D 0x40000,	 /* resolve path in target mntns */
 };
=20
 int aa_path_name(const struct path *path, int flags, char *buffer,
diff --git a/security/apparmor/mount.c b/security/apparmor/mount.c
index 2dfe26e99fc1..d246491bf293 100644
--- a/security/apparmor/mount.c
+++ b/security/apparmor/mount.c
@@ -231,7 +231,6 @@ static int path_flags(const struct aa_profile *profile,=
 const struct path *path)
  * @data: fs mount data (MAYBE NULL)
  * @binary: whether @data is binary
  * @devinfo: error str if (IS_ERR(@devname))
- * @pflags: extra path lookup flags for @mntpath
  * @ad: apparmor audit data structure
  *
  * Returns: 0 on success else error
@@ -240,7 +239,7 @@ static int match_mnt_path_str(struct aa_profile *profil=
e,
 			      const struct path *mntpath, char *buffer,
 			      const char *devname, const char *type,
 			      unsigned long flags, void *data, bool binary,
-			      const char *devinfo, int pflags,
+			      const char *devinfo,
 			      struct apparmor_audit_data *ad)
 {
 	struct aa_perms perms =3D { };
@@ -257,8 +256,8 @@ static int match_mnt_path_str(struct aa_profile *profil=
e,
=20
 	ad->mnt.type =3D type;
=20
-	error =3D aa_path_name(mntpath, path_flags(profile, mntpath) | pflags,
-			     buffer, &mntpnt, &ad->info, profile->disconnected);
+	error =3D aa_path_name(mntpath, path_flags(profile, mntpath), buffer,
+			     &mntpnt, &ad->info, profile->disconnected);
 	if (error)
 		return aa_audit_perm_error(&profile->label, AA_MAY_MOUNT,
 					   error, ad, audit_cb);
@@ -295,7 +294,6 @@ static int match_mnt_path_str(struct aa_profile *profil=
e,
  * @flags: mount flags to match
  * @data: fs mount data (MAYBE NULL)
  * @binary: whether @data is binary
- * @pflags: extra path lookup flags for @path
  * @ad: apparmor audit data structure
  *
  * Returns: 0 on success else error
@@ -303,8 +301,7 @@ static int match_mnt_path_str(struct aa_profile *profil=
e,
 static int match_mnt(struct aa_profile *profile, const struct path *path,
 		     char *buffer, const struct path *devpath, char *devbuffer,
 		     const char *type, unsigned long flags, void *data,
-		     bool binary, int pflags,
-		     struct apparmor_audit_data *ad)
+		     bool binary, struct apparmor_audit_data *ad)
 {
 	const char *devname =3D NULL, *info =3D NULL;
 	struct aa_ruleset *rules =3D profile->label.rules[0];
@@ -325,8 +322,7 @@ static int match_mnt(struct aa_profile *profile, const =
struct path *path,
 	}
=20
 	return match_mnt_path_str(profile, path, buffer, devname,
-				  type, flags, data, binary, info,
-				  pflags, ad);
+				  type, flags, data, binary, info, ad);
 }
=20
 int aa_remount(const struct cred *subj_cred,
@@ -350,7 +346,7 @@ int aa_remount(const struct cred *subj_cred,
 		return -ENOMEM;
 	error =3D fn_for_each(label, profile,
 			match_mnt(profile, path, buffer, NULL, NULL, NULL,
-				  flags, data, binary, 0, &ad));
+				  flags, data, binary, &ad));
 	aa_put_buffer(buffer);
=20
 	return error;
@@ -388,8 +384,7 @@ int aa_bind_mount(const struct cred *subj_cred,
=20
 	error =3D fn_for_each(label, profile,
 			match_mnt(profile, path, buffer, &old_path,
-				  old_buffer, NULL, flags, NULL, false, 0,
-				  &ad));
+				  old_buffer, NULL, flags, NULL, false, &ad));
 out:
 	aa_put_buffer(buffer);
 	aa_put_buffer(old_buffer);
@@ -420,7 +415,7 @@ int aa_mount_change_type(const struct cred *subj_cred,
 		return -ENOMEM;
 	error =3D fn_for_each(label, profile,
 			match_mnt(profile, path, buffer, NULL, NULL, NULL,
-				  flags, NULL, false, 0, &ad));
+				  flags, NULL, false, &ad));
 	aa_put_buffer(buffer);
=20
 	return error;
@@ -434,7 +429,6 @@ int aa_move_mount(const struct cred *subj_cred,
 	char *to_buffer =3D NULL, *from_buffer =3D NULL;
 	unsigned long mnt_flags =3D (flags & MOVE_MOUNT_CLONE) ?
 				  (MS_BIND | MS_REC) : MS_MOVE;
-	int pflags =3D 0;
 	int error;
 	DEFINE_AUDIT_MOUNT(ad, OP_MOUNT, subj_cred);
 	ad.mnt.flags =3D mnt_flags;
@@ -456,12 +450,10 @@ int aa_move_mount(const struct cred *subj_cred,
 	if (!to_buffer || !from_buffer)
 		goto out;
=20
-	if ((flags & MOVE_MOUNT_T_MNTNS) && !our_mnt(to_path->mnt))
-		pflags =3D PATH_TARGET_MNTNS;
 	error =3D fn_for_each(label, profile,
 			match_mnt(profile, to_path, to_buffer, from_path,
 				  from_buffer, NULL, mnt_flags, NULL, false,
-				  pflags, &ad));
+				  &ad));
 out:
 	aa_put_buffer(to_buffer);
 	aa_put_buffer(from_buffer);
@@ -538,12 +530,12 @@ int aa_new_mount(const struct cred *subj_cred, struct=
 aa_label *label,
 		error =3D fn_for_each(label, profile,
 				match_mnt(profile, path, buffer, dev_path,
 					  dev_buffer, type, flags, data,
-					  binary, 0, &ad));
+					  binary, &ad));
 	} else {
 		error =3D fn_for_each(label, profile,
 				match_mnt_path_str(profile, path, buffer,
 						   dev_name, type, flags, data,
-						   binary, NULL, 0, &ad));
+						   binary, NULL, &ad));
 	}
=20
 out:
diff --git a/security/apparmor/path.c b/security/apparmor/path.c
index 3443f5a86871..2494e8101538 100644
--- a/security/apparmor/path.c
+++ b/security/apparmor/path.c
@@ -116,14 +116,14 @@ static int d_namespace_path(const struct path *path, =
char *buf, char **name,
 	}
=20
 	/* resolve paths relative to chroot?*/
-	if ((flags & PATH_CHROOT_REL) && !(flags & PATH_TARGET_MNTNS)) {
+	if (flags & PATH_CHROOT_REL) {
 		struct path root;
 		get_fs_root(current->fs, &root);
 		res =3D __d_path(path, &root, buf, buflen);
 		path_put(&root);
 	} else {
 		res =3D d_absolute_path(path, buf, buflen);
-		if (!(flags & PATH_TARGET_MNTNS) && !our_mnt(path->mnt))
+		if (!our_mnt(path->mnt))
 			connected =3D 0;
 	}
=20
@@ -143,7 +143,7 @@ static int d_namespace_path(const struct path *path, ch=
ar *buf, char **name,
 			*name =3D buf;
 			goto out;
 		}
-	} else if (!(flags & PATH_TARGET_MNTNS) && !our_mnt(path->mnt))
+	} else if (!our_mnt(path->mnt))
 		connected =3D 0;
=20
 	*name =3D res;
diff --git a/security/apparmor/policy_unpack.c b/security/apparmor/policy_u=
npack.c
index 0965e2f65509..24fbce2e4322 100644
--- a/security/apparmor/policy_unpack.c
+++ b/security/apparmor/policy_unpack.c
@@ -1244,14 +1244,12 @@ static struct aa_profile *unpack_profile(struct aa_=
ext *e, char **ns_name)
 		goto fail;
=20
 	/* path_flags is optional */
-	if (aa_unpack_u32(e, &profile->path_flags, "path_flags")) {
-		profile->path_flags &=3D ~PATH_TARGET_MNTNS;
+	if (aa_unpack_u32(e, &profile->path_flags, "path_flags"))
 		profile->path_flags |=3D profile->label.flags &
 			PATH_MEDIATE_DELETED;
-	} else {
+	else
 		/* set a default value if path_flags field is not present */
 		profile->path_flags =3D PATH_MEDIATE_DELETED;
-	}
=20
 	info =3D "failed to unpack profile capabilities";
 	if (!aa_unpack_cap_low(e, &rules->caps.allow, NULL))
