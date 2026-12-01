Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094754;
	b=FOTuUHIa1z9REti76p913znHfOdjdkhc7jyWDRUFnyTP0sDZXKQ4dcfCJ8eUPnkSUIsy
	 V7Lh94O0OLAKalJnxmlhQ5BRTy+wr/40d8sbBI9455LlbZ9OuQO/JIRoE32DkjUclgDy0
	 Myi+L7qOXni6mMygpc6n3bG5F1gFDPKmY0Xx/qv/By+k1Zg+b06Gf1NpA6AKtcEFWnwMy
	 oE4bGYRMRkMDcvFxi5lVDw2w5AomAK4FIZOQa1WWlhmA+txw8NPlrjUg3nVKIp40x6mb0
	 r3ojtlm/6vmpYEPmN7leQZOQbT6kwJjCy/9T8oOaZO3L1UZgArPTD3DcMa0UQJu7WHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094754;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nbcMXYM/F/M6nbn7I5hxoxTNIhkT2lz0KbbNX71fUiM=;
	b=CUGeVRHb5su+pXYs1UUIecH8b9/PFESDFSA6gluvzMgXygIQMhiEyutuN/KhsdbYRwXw
	 yVkKUEa7yl0dgSIWrbElinB3+FLVqtDxzq30cG/axhPyK4RtnasD0q3LyR4wgTb2UQXD4
	 3yFGxWDMHsvoKqP0jXfUre/JVNHBP9/TZe7EuPeJSbxp4i/zl6prl076Y1ufJ5d1w/Y1i
	 O933bxkzCpvlJsEZF5TC86u4vA8CoIJPsx7h/w23KuaNsfKwr7LDr+128mNbEeW2Cfo21
	 cxR+nYeTkWisotC6sfEk1Hmf9Xv3O7xy0ZkgFfsl1IEH1iaFp5ZL7XuO3FbLxftwxFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAyiewPR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3EE26606A692;
	Tue,  1 Dec 2026 03:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAyiewPR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1E53D1F00A17;
	Tue,  1 Dec 2026 03:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094753;
	bh=nbcMXYM/F/M6nbn7I5hxoxTNIhkT2lz0KbbNX71fUiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FAyiewPRGaW0Se9mWo7RdeTgTQtH/Qc5ngX5wjSuJvxr9ELEs7ZKkwlWbc6sF4D76
	 QgzRMPDLXsC0Isep/LCXfuaEaX/6Vp267l9iiJQUosHr5DMcCxAyENBF7Xex7lanDC
	 3TUuKC4L+MIEhqHGV12MLdJMKl27Q4l0R1sp6u2nrLuoEP1mx/TOd9LSBtW8MFh4lZ
	 KFv/DjAnNILaNF7O74ycmw7UaDKYUtk4mAu+xcXng7idAU9sF7xxYXW6Y5quPKNrcy
	 i1A8ghDwWyluzus3zB6/LgS2vAKamlm2CH/cZOYrw0QsAY5YCY3BUvN5Hd1VuPklz5
	 fAAm1i++9A4iQ==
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
Subject: [RFC PATCH v9 29/29] MAINTAINERS: Add entry for NSEXEC
Date: Tue,  1 Dec 2026 05:10:01 +0200
Message-ID: <20261201031002.593830-30-jarkko@kernel.org>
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

Record maintainership and mailing list routing for nsexecs across
their uAPI headers, core implementation, documentation, and selftests.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index c72a281a8167..9a856e611796 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19976,6 +19976,17 @@ S:	Maintained
 F:	Documentation/core-api/symbol-namespaces.rst
 F:	scripts/nsdeps
 
+NSEXEC
+M:	David Howells <dhowells@redhat.com>
+M:	Jarkko Sakkinen <jarkko@kernel.org>
+L:	linux-fsdevel@vger.kernel.org
+S:	Maintained
+F:	Documentation/userspace-api/nsexec.rst
+F:	include/linux/nsexec.h
+F:	include/uapi/linux/nsexec.h
+F:	kernel/nsexec.c
+F:	tools/testing/selftests/nsexec/
+
 NTB AMD DRIVER
 M:	Basavaraj Natikar <Basavaraj.Natikar@amd.com>
 M:	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
-- 
2.47.3

